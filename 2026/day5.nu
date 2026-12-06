#!/usr/bin/env nu

use std/util repeat

type button = record<type: string, value: oneof<int, string, nothing>, replace: oneof<string, nothing>>

def parse-buttons []: string -> list<button> {
  split row ' '
  | each { |button|
    let op = $button | str trim -lc '[' | str trim -rc ']';
    if $op in ['oct', 'bksp'] {
      { type: $op }
    } else if ($op | str starts-with '*') {
      { type: '*', value: ($op | str trim -lc '*' | into int) }
    } else if ($op | str starts-with '/') {
      { type: '/', value: ($op | str trim -lc '/' | into int) }
    } else if ($op | str contains '->') {
      let parts = $op | split row '->';
      { type: 'replace', replace: ($parts | first), value: ($parts | last) }
    } else {
      { type: 'number', value: ($op | into int) }
    }
  }
  | default null value replace
}

def apply-button [b: button]: int -> int {
  let input = $in;
  let result = match $b.type {
    'oct' => ($input | format number | get octal | str replace '0o' '' | into int),
    'bksp' => ($input // 10),
    '*' => ($input * $b.value),
    '/' => ($input // $b.value),
    'replace' => ($input | into string | str replace -a $b.replace $b.value | into int),
    'number' => ($input * 10 + $b.value)
  };
  if $result > 9999 {
    $input
  } else {
    $result
  }
}

def part1 []: list<button> -> int {
  let buttons = $in;

  ($buttons | combinations 1)
  | append ($buttons | repeat 2 | flatten | combinations 2 | uniq)
  | append ($buttons | repeat 3 | flatten | combinations 3 | uniq)
  | each { reduce -f 0 { |it, acc| $acc | apply-button $it } }
  | uniq
  | math sum
}

def part2 []: list<button> -> int {
  let buttons = $in;
  mut seen = [];
  mut new = [0];

  while ($new | is-not-empty) {
    $new = $new
    | each { |num| $buttons | each { |b| $num | apply-button $b } }
    | flatten
    | uniq
    | difference $seen

    $seen = $seen | append $new;
  }

  $seen | math sum
}

def main [] {
  let buttons = cat inputs/day5.txt | parse-buttons;
  $buttons| part1 | print;
  $buttons| part2 | print;
}
