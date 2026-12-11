#!/usr/bin/env nu

def parse-ops [] {
  lines
  | parse -r 'acc = ((acc \+ (?<add>[\-0-9]+))|((?<sub>[\-0-9]+) \- acc))(?<cond> if acc (?<comp_op>[<>]) (?<comp>[\-0-9]+))?'
  | select add sub comp_op comp
  | update cells { detect type }
}

def apply-op [op: record]: int -> int {
  let input = $in;
  if ($op.comp_op? == '>' and $input <= $op.comp) or ($op.comp_op? == '<' and $input >= $op.comp) {
    return $input;
  }
  if $op.add? != null {
    return ($input + $op.add);
  }
  return ($op.sub - $input);
}

def part1 [] {
  parse-ops | reduce -f 2026 { |it,acc| $acc | apply-op $it }
}

def main [] {
  cat inputs/day11.txt | part1 | print;
}
