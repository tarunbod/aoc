#!/usr/bin/env nu

def part1 [] {
  let parts = lines | split row ':' | str trim | every 2 -s;
  let seed = $parts.0;
  let start = $parts.1 | into int | $in - 1;
  let len = $parts.2 | into int;


  let min_length = $start + $len;
  seq 1 (($min_length // ($seed | str length)) + 1)
  | reduce -f $seed { |it, acc|
    [
      $acc,
      ($acc | str substring ($it - 1)..<($it * 2 - 1) | str reverse)
    ] | str join
  }
  | str substring $start..<($start + $len)
}

def main [] {
  cat inputs/day8.txt | part1 | print;
}
