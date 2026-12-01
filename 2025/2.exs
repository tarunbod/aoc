defmodule Day2 do
  require Integer

  def is_id_invalid?(id, n \\ 2) when is_integer(id) do
    digits = Integer.digits(id)
    l = length(digits)
    if Integer.is_odd(l) do
      false
    else
      [fh, sh] = Enum.chunk_every(digits, div(l, n))
      Integer.undigits(fh) == Integer.undigits(sh)
    end
  end

  def part1(ranges) do
    ranges |> Enum.flat_map(fn range -> Enum.filter(range, &is_id_invalid?/1) end)
      |> Enum.sum()
      |> IO.puts
  end

  def part2(ranges) do
    invalid = fn id ->
      is_id_invalid?(id, 2) ||
      is_id_invalid?(id, 3)
    end

    ranges |> Enum.flat_map(fn range -> Enum.filter(range, invalid) end)
      |> Enum.sum()
      |> IO.puts
  end

  def run do
    {_, input} = File.read("inputs/2.txt")
    ranges = input
      |> String.trim
      |> String.split(",")
      |> Enum.map(fn range -> String.split(range, "-") end)
      |> Enum.map(fn [s, e] -> (Integer.parse(s) |> elem(0))..(Integer.parse(e) |> elem(0)) end)

    part1(ranges)
    part2(ranges)
  end
end

Day2.run()
