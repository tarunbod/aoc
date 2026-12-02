#!/usr/bin/env nu

def part1 [] {
  lines
  | into int
  | uniq -c
  | sort-by count
  | last 3
  | get value
  | math product
}

def part2 [] {
  lines
  | into int
  | uniq -c
  | sort-by count
  | first 3
  | get value
  | math product
}

def main [] {
  cat inputs/day1.txt | part1 | print;
  cat inputs/day1.txt | part2 | print;
}
