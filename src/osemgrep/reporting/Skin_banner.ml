(* Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md. *)
(*****************************************************************************)
(* Prelude *)
(*****************************************************************************)
(* The wordmark of the skins that start with a banner: a shield of three rows
 * of equal width, beside which the name, the tagline and the version form a
 * column.
 *)

(* Every row has the same width, so that the text column is aligned. The
   middle row holds the "</>" of the logo, whose slash has the accent colour. *)
let shield = [ ("▛▀▀▀▜", "", ""); ("▌<", "/", ">▐"); ("▝▚▄▞▘", "", "") ]
let frame : Fmt.style = `Fg (`Hi `Blue)
let accent : Fmt.style = `Fg `Yellow

let pp ~(margin : string) ppf : unit =
  let row ((before, slash, after) : string * string * string)
      (pp_text : Format.formatter -> unit) : unit =
    let framed ppf (glyphs : string) : unit =
      if not (String.equal glyphs "") then
        Fmt.(styled frame string) ppf glyphs
    in
    Fmt.pf ppf "%s%a" margin framed before;
    if not (String.equal slash "") then Fmt.(styled accent string) ppf slash;
    Fmt.pf ppf "%a  %t@." framed after pp_text
  in
  let faint (text : string) ppf : unit =
    Fmt.pf ppf "%a" Fmt.(styled `Faint string) text
  in
  match shield with
  | [ top; middle; bottom ] ->
      row top (fun ppf -> Fmt.pf ppf "%a" Fmt.(styled `Bold string) Brand.name);
      row middle (fun ppf -> Fmt.string ppf Brand.tagline);
      row bottom (faint (Printf.sprintf "version %s" Version.version))
  | _else_ -> ()
