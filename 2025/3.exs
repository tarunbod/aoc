defmodule Day3 do
  require Integer

  def max_joltage([head | tail]) do
    case tail do
      []  -> # IO.puts("Case 1: #{head}")
             head
      # [n] -> # IO.puts("Case 2: #{head} #{n}")
      #        head * 10 + n
      _   -> submaxes = Enum.map(tail, fn elem -> head * 10 + elem end) |> Enum.max
             # IO.puts("Case 3: #{head}, #{inspect(submaxes)}")
             tail_max_joltage = max_joltage(tail)
             max(submaxes, tail_max_joltage)
    end
  end

  def run do
    {_, input} = File.read("inputs/3.test.txt")
    banks = input
      |> String.split("\n", trim: true)
      |> Enum.map(fn line -> String.graphemes(line) |> Enum.map(&String.to_integer/1) end)

    result = banks |> Enum.sum_by(&max_joltage/1)
    IO.puts("")
    IO.inspect(result, charlists: :as_lists)
  end
end

Day3.run()
