(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(* Log source of the interfile phase timings ([Interfile_dispatch.timed],
   [Project_index.timed]); select it alone with
   SAMPARK_SHIELD_LOG_SRCS=semgrep.interfile_timing --verbose to get the phase
   table without the engine's own logging. *)
let src = Logs.Src.create "semgrep.interfile_timing"

module Log = (val Logs.src_log src : Logs.LOG)
