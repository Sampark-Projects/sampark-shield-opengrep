(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(*
   All unit tests for the commons library
*)
let tests =
  Testo.categorize_suites "Commons"
    [
      Unit_Hashtbl_.tests;
      Unit_immutable_buffer.tests;
      Unit_Pcre2_.tests;
      Unit_regexp_engine.tests;
      Unit_String_.tests;
      Unit_Utf8.tests;
      Unit_List_.tests;
      Unit_File.tests;
      Unit_Logs_.tests;
      Unit_Shield_env.tests;
    ]
