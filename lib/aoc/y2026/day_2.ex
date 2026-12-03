defmodule AOC.Y2026.Day2 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 2

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
    |> hd()
    |> String.graphemes()
  end

  @impl true
  def part_one(data, _opts) do
    travel(data)
  end

  @impl true
  def part_two(data, _opts) do
    data
    |> Enum.frequencies()
    |> greedy_travel()
  end

  defp travel(waypoints, current \\ "r")
  defp travel([], _), do: 0

  defp travel([waypoint | rest], current),
    do: travel(rest, waypoint) + distance(current, waypoint)

  defp greedy_travel(available, current \\ "r")
  defp greedy_travel(available, _) when map_size(available) == 0, do: 0

  defp greedy_travel(available, current) do
    # always take the most if possible
    {waypoint, count} =
      Enum.sort_by(
        available,
        fn {w, _} -> {distance(current, w), w} end,
        :desc
      )
      |> hd()

    updated_available = Map.delete(available, waypoint)

    greedy_travel(updated_available, waypoint) + 6 * (count - 1) + distance(current, waypoint)
  end

  defp distance(current, current), do: 6
  defp distance(current, waypoint), do: Math.mod(pos(waypoint) - pos(current), 6)

  defp pos("r"), do: 0
  defp pos("o"), do: 1
  defp pos("y"), do: 2
  defp pos("g"), do: 3
  defp pos("b"), do: 4
  defp pos("v"), do: 5
end
