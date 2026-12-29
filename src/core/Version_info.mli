(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(*
   Manipulation of Sampark Shield version info.

   The actual Sampark Shield version is in a generated file of its own.
   Use the Semver library to parse, print, and compare versions.
*)

(* The current Sampark Shield version (the parsed form of Version.version) *)
val version : Semver.t
val major : int
val minor : int
val patch : int

val version_semgrep : Semver.t
val major_semgrep : int
val minor_semgrep : int
val patch_semgrep : int
