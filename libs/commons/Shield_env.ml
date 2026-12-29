(* The environment variables of the program have a SAMPARK_SHIELD_ prefix.
 * Existing projects set the same variables with an OPENGREP_ or a SEMGREP_
 * prefix, and those names keep working. When several are set, the order of
 * precedence is SAMPARK_SHIELD_, OPENGREP_, SEMGREP_.
 *
 * The mapping is a textual substitution of the prefix, so
 * "SAMPARK_SHIELD_URL" also reads "OPENGREP_URL" and "SEMGREP_URL", and
 * "PYTEST_SEMGREP_LOG_LEVEL" also reads "PYTEST_SAMPARK_SHIELD_LOG_LEVEL".
 * Variables without one of the prefixes (e.g., HOME, NO_COLOR) are looked up
 * as they are.
 *)

(* by decreasing precedence *)
let prefixes : string list = [ "SAMPARK_SHIELD"; "OPENGREP"; "SEMGREP" ]

let names_of (var : string) : string list =
  let contains (prefix : string) : bool =
    match Str.search_forward (Str.regexp_string prefix) var 0 with
    | (_ : int) -> true
    | exception Not_found -> false
  in
  let renamed (from : string) (into : string) : string =
    Str.global_replace (Str.regexp_string from) into var
  in
  match List.find_opt contains prefixes with
  (* a variable that never had a SEMGREP_ name does not gain one *)
  | Some "OPENGREP" -> [ renamed "OPENGREP" "SAMPARK_SHIELD"; var ]
  | Some prefix -> List.map (renamed prefix) prefixes
  | None -> [ var ]

(* Like [Sys.getenv_opt] but treats an empty value as unset, matching the rest
 * of Sampark Shield's environment handling. *)
let getenv_nonempty (var : string) : string option =
  match USys.getenv_opt var with
  | Some "" -> None
  | x -> x

let getenv_with_name_opt (var : string) : (string * string) option =
  names_of var
  |> List.find_map (fun (name : string) ->
         getenv_nonempty name
         |> Option.map (fun (value : string) -> (name, value)))

let getenv_opt (var : string) : string option =
  getenv_with_name_opt var |> Option.map snd
