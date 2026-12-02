#!/usr/bin/env nu

def parse-program [] {
  $in
  | str replace -a 'r' '0'
  | str replace -a 'o' '1'
  | str replace -a 'y' '2'
  | str replace -a 'g' '3'
  | str replace -a 'b' '4'
  | str replace -a 'v' '5'
  | split chars
  | into int
}

def part1 []: list<int> -> int {
  let program = $in;
  mut counter = 0;
  mut total = 0;
  for c in $program {
    let inc = if $c == $counter {
      6;
    } else {
      (($c - $counter) mod 6);
    };
    $total += $inc;
    $counter = $c;
  }
  $total
}

def part2 []: list<int> -> int {
  let program = $in;
  let x = (
    $program
    | group-by
    | values
    | sort-by -r { first }
  );
  ($x | last 1) | append ($x | drop 1) | flatten | part1
}

def main [] {
  # let program = 'roygbvroygbvroygbv' | parse-program;
  let program = cat inputs/day2.txt | parse-program;
  $program | part1 | print;
  $program | part2 | print;
}
