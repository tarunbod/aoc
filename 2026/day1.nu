#!/usr/bin/env nu

def main [] {
  cat inputs/day1.txt | part1 | print;
  cat inputs/day1.txt | part2 | print;
}

def part1 [] {
  lines
  | into int
  | uniq -c
  | sort-by count
  | last 3
  | get value
  | reduce {|it,acc| $acc * $it }
}

def part2 [] {
  lines
  | into int
  | uniq -c
  | sort-by count
  | first 3
  | get value
  | reduce {|it,acc| $acc * $it }
}
