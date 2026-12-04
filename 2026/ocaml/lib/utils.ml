(* File reading *)
let read_file filename = In_channel.with_open_text filename In_channel.input_all
let read_lines filename = In_channel.with_open_text filename In_channel.input_lines

(* Debug helpers*)
let print_arr arr =
  arr |> Array.to_list |> List.map string_of_int |> String.concat "; " |> Printf.printf "[|%s|]\n"

(* Main process handling *)
let parse_args () =
  if Array.length Sys.argv <> 3 then (
    Printf.eprintf "Usage: %s <part> <input>\n" Sys.argv.(0);
    exit 1);

  let part = Sys.argv.(1) in
  let filename = Sys.argv.(2) in

  match part with
  | "1" -> (1, filename)
  | "2" -> (2, filename)
  | _ ->
      Printf.eprintf "Invalid part: %s\n" part;
      exit 1

let run part1 part2 =
  let part, filename = parse_args () in
  let input = read_lines filename in

  let result = match part with 1 -> part1 input | 2 -> part2 input | _ -> assert false in

  Printf.printf "Part %d: %d\n" part result
