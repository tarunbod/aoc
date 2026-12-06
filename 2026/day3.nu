#!/usr/bin/env nu

use std/util repeat

def is-square [corners: list<list<int>>] {
  let sorted = $corners | sort-by { first };
  $sorted.0.0 == $sorted.1.0 and $sorted.0.1 == $sorted.2.1 and $sorted.2.0 == $sorted.3.0 and $sorted.1.1 == $sorted.3.1 and ($sorted.1.1 - $sorted.0.1) == ($sorted.2.0 - $sorted.0.0)
}

def part1 [] {
  let grid = lines | each { str trim | split chars };
  let len = $grid | length;

  let trees = (
    $grid
    | enumerate
    | each { |i|
      $i.item
      | enumerate
      | each { |j| if $j.item == '#' { [$i.index $j.index] } }
      | compact
    }
    | compact -e
    | flatten
  );

  $trees
  | each { |t|
    (($t.0 + 1)..<$len | zip ($t.1 | repeat $len))
    | zip ($t.0 | repeat $len | zip ($t.1 + 1)..<$len)
    | each { append [[$in.0.0 $in.1.1]] | prepend [$t] }
  }
  | flatten
  | where { all { $in in $trees } }
  | length
}

def part2 [] {
}

def main [] {
  cat inputs/day3.txt | part1 | print;
  #cat inputs/day3.txt | part2 | print;
}
