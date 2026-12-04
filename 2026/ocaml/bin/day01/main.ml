open Aoc

let count_freq input = 
  let freq : (string, int) Hashtbl.t = Hashtbl.create 16 in
  
  List.iter
    (fun line ->
      if Hashtbl.mem freq line then (
        let count = Hashtbl.find freq line in
        Hashtbl.replace freq line (count + 1)
      ) else 
        Hashtbl.replace freq line 1
    )
    input;
  freq

let part1 input =
  let freq = count_freq input in
  let entries = Hashtbl.to_seq freq |> List.of_seq in
  let sorted = 
    List.sort 
     (fun (_, v1) (_, v2) -> compare v2 v1)
     entries
  in
  
  let top_common = 3 in
  let common = 
    List.take top_common sorted 
    |> List.map (fun (key, _) -> int_of_string key)
  in

  let product = List.fold_left ( * ) 1 common in
  product

let part2 input = 
  let freq = count_freq input in
  let entries = Hashtbl.to_seq freq |> List.of_seq in
  let sorted = 
    List.sort 
     (fun (_, v1) (_, v2) -> compare v1 v2)
     entries
  in
  
  let top_common = 3 in
  let common = 
    List.take top_common sorted 
    |> List.map (fun (key, _) -> int_of_string key)
  in

  let product = List.fold_left ( * ) 1 common in
  product

let () = Utils.run part1 part2
