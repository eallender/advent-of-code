open Aoc

let to_index waypoint =
  match waypoint with
  | 'r' -> 0
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | _ -> failwith "Invalid waypoint"

let part1 input =
  let total = ref 0 in
  let prev = ref 0 in
  List.iter
    (fun line ->
      String.iter
        (fun char ->
          let curr = to_index char in
          Printf.printf "Char: %c\n" char;
          let dist = ref (curr - !prev) in
          if !dist < 1 then dist := !dist + 6;
          total := !total + !dist;
          Printf.printf "Current: %d, Previous: %d, Dist: %d\n" curr !prev !dist;
          prev := curr)
        line)
    input;

  !total

let part2 input = 0
let () = Utils.run part1 part2
