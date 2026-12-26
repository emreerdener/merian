-- Gemini omits optional usage counters that are zero. The receipt keeps them as
-- null, and usageConsistent is true only when each optional counter is valid or
-- omitted and the provider total balances with omitted counters read as zero.
-- Pricing applies that same reading instead of leaving balanced usage unpriced.
-- Invalid counters keep usageConsistent false and therefore stay unresolved.
SET lock_timeout = '5s';
SET statement_timeout = '1min';

CREATE OR REPLACE FUNCTION internal.price_gemini_receipt(p_receipt JSONB,p_at TIMESTAMPTZ)
RETURNS TABLE(cost BIGINT,version TEXT) LANGUAGE PLPGSQL STABLE SET search_path = '' AS $$
DECLARE prompt BIGINT; candidate BIGINT; total BIGINT; thinking BIGINT; cached BIGINT; tool BIGINT;
BEGIN
 IF NOT COALESCE(internal.gemini_response_receipt_valid(p_receipt),FALSE)
  OR p_receipt->'usageConsistent' IS DISTINCT FROM 'true'::JSONB THEN RETURN; END IF;
 prompt:=(p_receipt#>>'{usage,promptTokens}')::BIGINT;
 candidate:=(p_receipt#>>'{usage,candidateTokens}')::BIGINT;
 total:=(p_receipt#>>'{usage,totalTokens}')::BIGINT;
 thinking:=COALESCE((p_receipt#>>'{usage,thinkingTokens}')::BIGINT,0);
 cached:=COALESCE((p_receipt#>>'{usage,cachedTokens}')::BIGINT,0);
 tool:=COALESCE((p_receipt#>>'{usage,toolTokens}')::BIGINT,0);
 -- Required counters are never defaulted: a null here leaves liability unresolved.
 IF (cached<=prompt AND total=prompt+candidate+thinking+tool) IS NOT TRUE THEN RETURN; END IF;
 RETURN QUERY SELECT pg_catalog.round(
    (prompt-cached+tool)*price.prompt_usd_per_million
    +cached*price.cached_usd_per_million
    +(candidate+thinking)*price.output_usd_per_million
 )::BIGINT,price.version
 FROM internal.ai_model_pricing AS price
 WHERE price.model=p_receipt->>'returnedModel'
   -- Generation 3 standard tariffs are modality-independent. Older models need
   -- modality evidence and remain unresolved here rather than assuming text.
   AND price.model IN ('gemini-3.8-flash','gemini-3.5-flash-lite') AND price.input_modality='text'
   AND price.effective_from<=p_at AND (price.effective_to IS NULL OR p_at<price.effective_to);
END;
$$;
REVOKE ALL ON FUNCTION internal.price_gemini_receipt(JSONB,TIMESTAMPTZ) FROM PUBLIC,anon,authenticated,service_role;

RESET lock_timeout;
RESET statement_timeout;
