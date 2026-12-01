def count_removable(grid, size)
  total = 0
  removable = []
  for y in 0...size do
    for x in 0...size do
      next if grid[y][x] != '@'
      count = 0
      count += 1 if y > 0 and grid[y-1][x] == '@'
      count += 1 if y < size - 1 and grid[y+1][x] == '@'
      count += 1 if x > 0 and grid[y][x-1] == '@'
      count += 1 if x < size - 1 and grid[y][x+1] == '@'
      count += 1 if y > 0 and x > 0 and grid[y-1][x-1] == '@'
      count += 1 if y > 0 and x < size - 1 and grid[y-1][x+1] == '@'
      count += 1 if y < size - 1 and x > 0 and grid[y+1][x-1] == '@'
      count += 1 if y < size - 1 and x < size - 1 and grid[y+1][x+1] == '@'
      if count < 4
        total += 1
        removable << [y, x]
      end
    end
  end
  [total, removable]
end

def part1(grid, size)
  count_removable(grid, size)[0]
end

def part2(grid, size)
  total = 0
  while true do
    removed, positions = count_removable(grid, size)
    break if removed == 0
    total += removed
    positions.each { |y, x| grid[y][x] = '.' }
  end
  total
end

def main
  grid = File.readlines("inputs/4.txt").map { |line| line.chomp.chars }
  size = grid.length

  puts part1(grid, size)
  puts part2(grid, size)
end

main
