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

let calc_dist curr prev =
  let dist = ref (curr - !prev) in
  if !dist < 1 then dist := !dist + 6;
  !dist

let part1 input =
  let total = ref 0 in
  let prev = ref 0 in
  List.iter
    (fun line ->
      String.iter
        (fun char ->
          let curr = to_index char in
          total := !total + calc_dist curr prev;
          prev := curr)
        line)
    input;

  !total

let calc_instruct lines =
  let counts = Array.make 6 0 in
  List.iter
    (fun line ->
      String.iter
        (fun char ->
          let index = to_index char in
          counts.(index) <- counts.(index) + 1)
        line)
    lines;
  counts

let wrap i = ((i mod 6) + 6) mod 6

let find_farthest prev counts =
  let index = ref prev in
  while counts.(!index) == 0 do
    index := wrap (!index - 1)
  done;
  index

let part2 input =
  let counts = calc_instruct input in
  let prev = ref 0 in
  let dist = ref 0 in

  while Array.fold_left ( + ) 0 counts > 0 do
    let curr = find_farthest !prev counts in
    counts.(!curr) <- counts.(!curr) - 1;
    dist := !dist + calc_dist !curr prev;
    prev := !curr
  done;
  !dist

let () = Utils.run part1 part2
