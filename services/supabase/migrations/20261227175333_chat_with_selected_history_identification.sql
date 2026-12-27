SET lock_timeout='5s';
SET statement_timeout='2min';

-- Having history no longer forces the default-off immutable chat protocol. An
-- enrolled observation keeps ordinary chat until the server cutover opens or an
-- immutable turn or execution fence exists for it. Those three remain sticky.
CREATE OR REPLACE FUNCTION internal.insight_chat_requires_context(p_scan_id UUID)
RETURNS BOOLEAN LANGUAGE SQL STABLE SECURITY INVOKER SET search_path='' AS $$
    SELECT COALESCE((SELECT chat_execution_enabled FROM internal.observation_history_rollout WHERE singleton),FALSE)
        OR EXISTS(SELECT 1 FROM internal.insight_chat_execution_fences WHERE scan_id=p_scan_id)
        OR EXISTS(SELECT 1 FROM public.insight_chat_messages m
            JOIN internal.insight_chat_turn_contexts c ON c.message_id=m.id WHERE m.scan_id=p_scan_id);
$$;

-- Selecting or reviewing an analysis changes history, not the scan row. Ordinary
-- chat therefore reads the selected identification here and keeps observation
-- facts from the scan. NULL means the scan row is the identification.
CREATE FUNCTION public.get_insight_chat_selected_identification(p_owner_id UUID,p_scan_id UUID)
RETURNS JSONB LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path='' SET statement_timeout='5s' AS $function$
DECLARE history internal.observation_histories; evidence internal.observation_analysis_results; review JSONB;
 source JSONB; chosen JSONB; selected UUID;
BEGIN
 PERFORM internal.require_service_role();
 SELECT h.* INTO history FROM internal.observation_histories h JOIN public.scans s ON s.id=h.observation_id
  WHERE h.observation_id=p_scan_id AND s.user_id=p_owner_id AND NOT s.is_tombstoned;
 IF NOT FOUND OR NOT history.selection_initialized THEN RETURN NULL; END IF;
 SELECT * INTO evidence FROM internal.observation_analysis_results
  WHERE observation_id=p_scan_id AND analysis_id=history.selected_analysis_id;
 SELECT review_snapshot INTO review FROM internal.observation_analysis_authorities
  WHERE observation_id=p_scan_id AND analysis_id=history.selected_analysis_id;
 IF evidence.analysis_id IS NULL OR review IS NULL OR history.active_projection IS NULL THEN
  RAISE EXCEPTION 'field_chat_context_unavailable' USING ERRCODE='55000'; END IF;
 source:=evidence.result_snapshot||review;
 -- Retained results use the wire name; the scan row and chat use this name.
 IF NOT source?'ai_confidence_score' THEN
  source:=source||jsonb_build_object('ai_confidence_score',source->'confidence_score'); END IF;
 selected:=NULLIF(history.active_projection->>'species_id','')::UUID;
 chosen:=(internal.insight_chat_context_projection(source)-ARRAY['timestamp','gps_elevation','weather_condition',
   'weather_temperature_f','semantic_location','current_month','time_of_day','depth_scale_text','zoom_factor',
   'user_observation_context','metrics_qualified'])
  ||jsonb_build_object('species_dictionary',internal.insight_chat_dictionary_context(selected),
   'confirmed_species',internal.insight_chat_dictionary_context(NULLIF(source->>'confirmed_species_id','')::UUID));
 -- The first analysis is the scan row's own result, which can hold detail its
 -- wire response omitted. Only a later analysis replaces that detail with null.
 IF evidence.ordinal=1 THEN
  SELECT jsonb_object_agg(key,value) INTO chosen FROM jsonb_each(chosen)
   WHERE source?key OR key IN ('species_dictionary','confirmed_species');
 ELSE
  SELECT jsonb_object_agg(key,NULL)||chosen INTO chosen FROM unnest(ARRAY[
   'ai_confidence_score','inference_tier','ai_reasoning','image_quality_score','blur_score','ecology_type','life_stage',
   'reproductive_condition','estimated_size_cm','individual_count','sex','sex_confidence','sex_evidence',
   'is_invasive','invasive_status_region','invasive_rationale','invasive_confidence','is_biological_subject',
   'user_identification_override','user_confirmed_identification','user_review_state',
   'confirmed_species_id','confirmed_species_identity_revision','species_id']) key;
 END IF;
 RETURN chosen;
END;
$function$;
REVOKE ALL ON FUNCTION public.get_insight_chat_selected_identification(UUID,UUID) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.get_insight_chat_selected_identification(UUID,UUID) TO service_role;
INSERT INTO internal.privileged_routine_grants(role_name,routine_signature,purpose) VALUES
 ('service_role','public.get_insight_chat_selected_identification(uuid,uuid)',
  'Owner-bound read of the selected history identification for ordinary Insight chat; never admission, quota or mutation.');

NOTIFY pgrst,'reload schema';
RESET statement_timeout;
RESET lock_timeout;
