#!/usr/bin/env nu

let LOOKUP = {
  'r': 0
  'o': 1
  'y': 2
  'g': 3
  'b': 4
  'v': 5
};

def parse-program [] {
  split chars | each { |c| $LOOKUP | get $c }
}

def distance [start: int, end: int] {
  let d = ($end - $start) mod 6;
  if $d == 0 { 6 } else { $d }
}

def program-distance []: list<int> -> int {
  prepend 0
  | window 2
  | each { |w| distance $w.0 $w.1 }
  | math sum
}

alias part1 = program-distance

def part2 []: list<int> -> int {
  let x = (
    | group-by
    | values
    | sort-by -r { first }
  );
  ($x | last 1) | append ($x | drop 1) | flatten | program-distance
}

def main [] {
  let program = cat inputs/day2.txt | parse-program;
  $program | part1 | print;
  $program | part2 | print;
}
