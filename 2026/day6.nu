#!/usr/bin/env nu

# answers so far:
# 1087 - too low
# 1278 - too high

use std/util repeat;

def parse-graph-edges []: string -> list<list<int>> {
  $in
  | lines
  | each { |l|
    split row '-'
    | {
      from: ($in.0 | into int),
      to: ($in.1 | split row ',' | into int)
    }
  }
  | flatten
  | each { [$in.from $in.to] }
}

def part1 [edgelist: list<list<int>>] {
  let nums = $edgelist | flatten | uniq;

  # corners of the grid/graph are those farthest away from the center, with
  # only two neighbors. run dikstra starting at each corner, and find the
  # vertex that is equidistant from all 4 corners.
  let corners = (
    $edgelist
    | flatten
    | uniq -c
    | where count == 2
    | get value
  );

  $corners | each { |start|
    print $"start = ($start)";
    mut dist = (($nums | length | math sqrt | into int) * 2 + 1) | repeat (($nums | math max) + 1);
    mut q = $nums | each {};
    $dist = $dist | update $start 0;

    # this is a pretty inefficient implementation of dijkstra because the graph
    # is only represented as a list of edgges, and as a result it has to sort q
    # on every loop iteration to find min dist[u] in q, and i'm too lazy to
    # make it faster because i'd have to implement a priority queue in nushell.
    while ($q | is-not-empty) {
      let copy_dist = $dist | each {};
      let u = $q | sort-by { |_u| $copy_dist | get $_u } | first;
      $q = $q | where $it != $u;
      let vertices = $edgelist | where { $u in $in } | each { where $it != $u } | flatten;
      for v in $vertices {
        let alt = ($dist | get $u) + 1;
        if $alt < ($dist | get $v) {
          $dist = $dist | update $v $alt;
        }
      }
    }
    $dist | enumerate | where { $in.item == (($nums | length | math sqrt | into int) // 2 * 2) } | get index
  }
  | flatten
  | uniq -c
  | sort-by -r count
  | get value
  | first
}

def part2 [] {
}

def main [] {
  let edges = cat inputs/day6.txt | parse-graph-edges;
  part1 $edges | print;
}
