def part1(problems)
  problems.map { |p| p[1].map(&:to_i).reduce(&p[0]) }.sum
end

def part2(problems)
  puts (problems.map do |operator, nums|
    max_length = nums.map(&:length).max
    nums.map { |n| ([""] * (max_length - n.length)) + n.chars }
  end.inspect)
end

def main
  lines = File.readlines("inputs/6.test.txt")
  n_columns = (lines.first.length.to_f / lines.first.split.length).ceil
  puts n_columns

  # problems = lines.map do |l|
  #   p = l.chomp.split.map { |p| if "*+".include?(p) then p.to_sym else p end }
  # end.transpose.map { |p| [p.last, p[0...-1]] }
end

main
