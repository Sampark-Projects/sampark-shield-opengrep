(* Copyright (C) 2026 Sampark Softwares Pvt Ltd
 *
 * The SAMPARK_SHIELD_*, OPENGREP_* and SEMGREP_* names of a variable.
 *)

let t = Testo.create

(* These names are used by no other code, so the tests can leave them set to
   the empty string, which counts as unset. *)
let shield = "SAMPARK_SHIELD_UNIT_TEST_VAR"
let opengrep = "OPENGREP_UNIT_TEST_VAR"
let semgrep = "SEMGREP_UNIT_TEST_VAR"

let with_env (bindings : (string * string) list) (f : unit -> unit) : unit =
  let clear () =
    [ shield; opengrep; semgrep ]
    |> List.iter (fun (name : string) -> Unix.putenv name "")
  in
  Common.protect ~finally:clear (fun () ->
      clear ();
      bindings
      |> List.iter (fun ((name : string), (value : string)) ->
             Unix.putenv name value);
      f ())

let check_names (var : string) (expected : string list) () : unit =
  Alcotest.(check (list string)) var expected (Shield_env.names_of var)

let check_value ~(looked_up : string) (bindings : (string * string) list)
    (expected : (string * string) option) () : unit =
  with_env bindings (fun () ->
      Alcotest.(check (option (pair string string)))
        looked_up expected
        (Shield_env.getenv_with_name_opt looked_up))

let tests =
  Testo.categorize "Shield_env"
    [
      t "names of a SAMPARK_SHIELD_ variable"
        (check_names shield [ shield; opengrep; semgrep ]);
      t "names of a SEMGREP_ variable"
        (check_names semgrep [ shield; opengrep; semgrep ]);
      t "names of an OPENGREP_ variable"
        (check_names opengrep [ shield; opengrep ]);
      t "names of a variable with a prefix before the name"
        (check_names "PYTEST_SEMGREP_LOG_LEVEL"
           [
             "PYTEST_SAMPARK_SHIELD_LOG_LEVEL";
             "PYTEST_OPENGREP_LOG_LEVEL";
             "PYTEST_SEMGREP_LOG_LEVEL";
           ]);
      t "names of an unrelated variable" (check_names "NO_COLOR" [ "NO_COLOR" ]);
      t "SAMPARK_SHIELD_ is read"
        (check_value ~looked_up:shield [ (shield, "a") ] (Some (shield, "a")));
      t "OPENGREP_ is still read"
        (check_value ~looked_up:shield
           [ (opengrep, "b") ]
           (Some (opengrep, "b")));
      t "SEMGREP_ is still read"
        (check_value ~looked_up:shield [ (semgrep, "c") ] (Some (semgrep, "c")));
      t "SAMPARK_SHIELD_ wins over the other names"
        (check_value ~looked_up:semgrep
           [ (shield, "a"); (opengrep, "b"); (semgrep, "c") ]
           (Some (shield, "a")));
      t "OPENGREP_ wins over SEMGREP_"
        (check_value ~looked_up:semgrep
           [ (opengrep, "b"); (semgrep, "c") ]
           (Some (opengrep, "b")));
      t "an empty value counts as unset"
        (check_value ~looked_up:shield
           [ (shield, ""); (semgrep, "c") ]
           (Some (semgrep, "c")));
      t "no name is set" (check_value ~looked_up:shield [] None);
    ]
