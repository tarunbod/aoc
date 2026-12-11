#!/usr/bin/env nu

def parse-instructions [] {
  let instructions = $in | lines;
  (
    $instructions
    | parse "{loc} is at {x},{y}"
    | insert type "at"
    | update x { into int }
    | update y { into int }
  )
  | append (
    $instructions
    | parse "{loc} is {dx},{dy} from {from}"
    | insert type "from"
    | update dx { into int }
    | update dy { into int }
  )
  | append (
    $instructions
    | parse "{loc} is between {start} and {end}"
    | insert type "between"
  )
}

def resolve-location [instructions: list<record>, loc: string] {
  print $loc;
  let instruction = $instructions | where loc == $loc | get 0;
  match $instruction.type {
    "at" => {
      return [$instruction.x $instruction.y]
    },
    "from" => {
      let from_loc = resolve-location $instructions $instruction.from;
      [($from_loc.0 + $instruction.dx) ($from_loc.1 + $instruction.dy)]
    },
    "between" => {
      let start = resolve-location $instructions $instruction.start;
      let end = resolve-location $instructions $instruction.end;
      [(($start.0 + $end.0) // 2), (($start.1 + $end.1) // 2)]
    }
  }
}

def location-closure [instructions: list<record>, loc: string] {
  let instruction = $instructions | where loc == $loc | get -o 0;
  if $instruction == null {
    return [$loc]
  };
  let closure = [$instruction.loc];
  match $instruction.type {
    "at" => {
      $closure
    },
    "from" => {
      let from_loc = location-closure $instructions $instruction.from;
      $closure | append $from_loc
    },
    "between" => {
      let start = location-closure $instructions $instruction.start;
      let end = location-closure $instructions $instruction.end;
      $closure | append $start | append $end
    }
  }
}

def part1 [instructions: list<record>] {
  resolve-location $instructions "SHOVEL" | str join ","
}

def part2 [instructions: list<record>] {
  location-closure $instructions "X"
}

def main [] {
  let instructions = cat inputs/day7.txt | parse-instructions;
#part1 $instructions | print;
  part2 $instructions | print;
}
