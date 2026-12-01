defmodule AOC.Y2026.Day1 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 1

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
    |> Enum.map(&String.to_integer/1)
  end

  @impl true
  def part_one(data, _opts) do
    data
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.product_by(&elem(&1, 0))
  end

  @impl true
  def part_two(data, _opts) do
    data
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(3)
    |> Enum.product_by(&elem(&1, 0))
  end
end
