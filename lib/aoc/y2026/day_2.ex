defmodule AOC.Y2026.Day2 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 2

  @fixed %{
    "r" => 0,
    "o" => 1,
    "y" => 2,
    "g" => 3,
    "b" => 4,
    "v" => 5
  }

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

  defp travel(waypoints), do: travel(waypoints, "r")

  defp travel([], _), do: 0

  defp travel([waypoint | rest], current),
    do: travel(rest, waypoint) + distance(current, waypoint)

  defp greedy_travel(available), do: greedy_travel(available, "r")

  defp greedy_travel(available, current) do
    # always take the most if possible
    {dist, waypoint} =
      Enum.map(available, fn
        {w, 0} -> {-1, w}
        {w, _} -> {distance(current, w), w}
      end)
      |> Enum.sort(:desc)
      |> hd()

    if dist == -1 do
      0
    else
      greedy_travel(Map.update(available, waypoint, 0, fn v -> v - 1 end), waypoint) + dist
    end
  end

  defp distance(current, waypoint) do
    current_pos = @fixed[current]
    waypoint_pos = @fixed[waypoint]

    if current_pos >= waypoint_pos do
      6 - current_pos + waypoint_pos
    else
      waypoint_pos - current_pos
    end
  end
end
