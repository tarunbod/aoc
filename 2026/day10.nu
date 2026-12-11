#!/usr/bin/env nu

def parse-input [] {
  lines
  | split list ""
  | each {
    let grid = $in | each { split chars };
    let points = (
      $grid
      | enumerate
      | each -f { |row|
        $row.item
        | enumerate
        | where { $in.item in ['@', '#', 'S'] }
        | each { |cell|
          { pos: [$row.index, $cell.index], type: $cell.item }
        }
      }
    );
    {
      grid: $grid,
      robots: ($points | where type == '@' | get pos),
      crystals: ($points | where type == '#' | get pos),
      shelters: ($points | where type == 'S' | get pos),
    }
  }
}

def bfs [grid: list<list<string>>, start: list<int>, ends: list<list<int>>, walls: list<list<int>>] {
  mut q = [$start];
  mut explored = [$start];
  mut parents = [];
  while ($q | is-not-empty) {
    let v = $q | first;
    $q = $q | skip 1;
    if $v in $ends {
      # TODO
    }
    let neighbors = (
      [[0, 1], [0, -1], [1, 0], [-1, 0]]
      | each { [($v.0 + $in.0), ($v.1 + $in.1)] }
      | where {
        $in not-in $explored and $in not-in $walls and (
          $in.0 >= 0 and
          $in.1 >= 0 and
          $in.0 < ($grid | length) and
          $in.1 < ($grid.0 | length)
        )
      }
    );
    $explored ++= $neighbors
    $q ++= $neighbors
    $parents = $neighbors | reduce -f $parents { |it, acc| $acc | append { node: $it, parent: $v } }
  }
  $parents
}

def path-length [end: list<int>]: table<node: list<int>> -> int {
  let parents = $in;
  mut pos = $end;
  mut len = 0;
  loop {
    let pos_parents = $parents | where node == $pos;
    if ($pos_parents | is-empty) {
      break;
    }
    $pos = $pos_parents | first | get parent;
    $len += 1;
  }
  $len
}

def part1 [] {
  let regions = parse-input;
  $regions | each { |region|
    $region.robots | each -f { |robot|
      let parents = bfs $region.grid $robot $region.shelters $region.crystals;

      $region.shelters
      | each { |shelter| $parents | path-length $shelter }
      | where $it != 0
      | first
    }
    | math sum
  }
  | math product
}

def part2 [] {
  let regions = parse-input;
}

def main [] {
  pbpaste | part1 | table -e | print;
}
