defmodule AOC.Y2026.Day4 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 4

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
  end

  @impl true
  def part_one(data, _opts) do
    General.map_sum(data, &shortest_instruction_sequence/1)
  end

  @impl true
  def part_two(data, _opts) do
    data
    |> Enum.join("")
    |> shortest_instruction_sequence()
  end

  defp shortest_instruction_sequence(s) do
    (1..String.length(s)
     |> Stream.take_while(&(!valid_instruction_sequence?(s, &1)))
     |> Enum.to_list()
     |> length()) + 1
  end

  defp valid_instruction_sequence?(s, chunk_size) do
    s
    |> AOCString.chunk_every(chunk_size)
    |> Enum.map(fn chunk ->
      if String.length(chunk) == chunk_size,
        do: chunk,
        else: String.pad_trailing(chunk, chunk_size, "?")
    end)
    |> Enum.map(&String.graphemes/1)
    |> Matrix.transpose()
    |> Enum.map(&Enum.uniq/1)
    |> Enum.all?(&(length(&1) == 1 or (length(&1) == 2 and "?" in &1)))
  end
end
