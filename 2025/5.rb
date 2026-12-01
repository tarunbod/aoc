def part1(ranges, ingredients)
  ingredients.count { |i| ranges.any? { |r| r.include?(i) } }
end

def part2(ranges)
  compacted_ranges = ranges.sort_by { |r| r.begin }.reduce([]) do |acc, r|
    overlap = acc.find_index { |p| p.include?(r.begin) || r.include?(p.begin) }
    if overlap != nil
      acc[overlap] = ([r.begin, acc[overlap].begin].min)..([r.end, acc[overlap].end].max)
    else
      acc << r
    end
    acc
  end
  compacted_ranges.map(&:size).sum
end

def main
  lines = File.readlines("inputs/5.txt").map(&:chomp)
  _ranges, _ingredients = lines.slice_after("").to_a
  ranges = _ranges[0...-1].map { |r| s, e = r.split("-").map(&:to_i); s..e }
  ingredients = _ingredients.map(&:to_i)

  puts part1(ranges, ingredients)
  puts part2(ranges)
end

main
