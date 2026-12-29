(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(* Semgrep text output. For the JSON output see Cli_json_output.ml *)

(* is_ci_invocation keeps the blocking and non-blocking findings in
 * separate groups and appends the "RULES FIRED" sections, like the
 * the Python CLI text formatter does for 'sampark-shield ci' *)
val pp_cli_output :
  max_chars_per_line:int ->
  max_lines_per_finding:int ->
  show_dataflow_traces:bool ->
  interfile_dedup_by:Core_match.interfile_dedup_by ->
  is_interfile:(Rule_ID.t -> bool) ->
  ?is_ci_invocation:bool ->
  Format.formatter ->
  Semgrep_output_v1_t.cli_output ->
  unit

(* internals, used also for incremental display of matches *)
val pp_text_outputs :
  max_chars_per_line:int ->
  max_lines_per_finding:int ->
  show_dataflow_traces:bool ->
  interfile_dedup_by:Core_match.interfile_dedup_by ->
  is_interfile:(Rule_ID.t -> bool) ->
  Format.formatter ->
  Semgrep_output_v1_t.cli_match list ->
  unit
