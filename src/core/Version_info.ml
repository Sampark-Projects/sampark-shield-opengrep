(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(*
   Details about the Semgrep version for this build.

   The Semgrep version string comes from a generated file.

   TODO: merge with Version.ml instead?
*)

let version =
  match Semver.of_string Version.version with
  | Some x -> x
  | None ->
      failwith
        ("Cannot parse the Sampark Shield version string found in the Version module: "
       ^ Version.version)

let major, minor, patch = version

let version_semgrep =
  match Semver.of_string Version.version_semgrep with
  | Some x -> x
  | None ->
      failwith
        ("Cannot parse the rule format version string \
          found in the Version module: "
       ^ Version.version_semgrep)

let major_semgrep, minor_semgrep, patch_semgrep = version_semgrep
