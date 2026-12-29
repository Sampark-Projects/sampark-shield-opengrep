(** The environment variables of the program, under their SAMPARK_SHIELD_*
    names and under the OPENGREP_* and SEMGREP_* names that existing projects
    use. *)

val names_of : string -> string list
(** [names_of var] is the list of the names under which [var] is read, by
    decreasing precedence: "SAMPARK_SHIELD_URL" and "SEMGREP_URL" both give
    ["SAMPARK_SHIELD_URL"; "OPENGREP_URL"; "SEMGREP_URL"]. An OPENGREP_* name
    gives its SAMPARK_SHIELD_* name and itself. Any other variable gives only
    itself. *)

val getenv_nonempty : string -> string option
(** [getenv_nonempty var] looks up exactly [var], with no other name, treating
    an empty value as unset. Use it to tell whether a specific name is set; use
    {!getenv_opt} to read a variable's value. *)

val getenv_with_name_opt : string -> (string * string) option
(** [getenv_with_name_opt var] is {!getenv_opt} paired with the name of the
    variable the value was read from, so that a diagnostic can refer to the
    name the user actually set. *)

val getenv_opt : string -> string option
(** [getenv_opt var] looks up [var] in the environment under each of
    {!names_of}[ var] and returns the first value that is set. Empty values are
    treated as unset. Its signature matches the [~env] lookup expected by
    {!Cmdliner.Cmd.eval_value}. *)
