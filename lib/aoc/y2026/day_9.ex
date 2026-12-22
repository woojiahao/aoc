defmodule AOC.Y2026.Day9 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 9

  @dirs [
    {1, 0},
    {-1, 0},
    {0, 1},
    {0, -1}
  ]
  @blocked [nil, "#"]

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
    |> Data.parse_as_grid()
  end

  @impl true
  def part_one({grid, m, _}, _opts) do
    fill_grid(grid, m)
  end

  @impl true
  def part_two(_data, _opts) do
    :not_implemented
  end

  defp fill_grid(grid, m) do
    new_shapes = deduce_shapes(grid)
    grid = Map.merge(grid, new_shapes)
    print_grid(grid, m)
    IO.puts("")

    if map_size(new_shapes) == 0 do
      grid
    else
      fill_grid(grid, m)
    end
  end

  defp deduce_shapes(grid) do
    damaged_traces = grid |> Enum.filter(&(elem(&1, 1) == ".")) |> Enum.map(&elem(&1, 0))

    new_traces =
      damaged_traces
      |> Enum.filter(fn {r, c} ->
        find_trace(grid[{r - 1, c}], grid[{r, c - 1}], grid[{r + 1, c}], grid[{r, c + 1}]) != "."
      end)
      |> Enum.map(fn {r, c} ->
        {{r, c},
         find_trace(grid[{r - 1, c}], grid[{r, c - 1}], grid[{r + 1, c}], grid[{r, c + 1}])}
      end)
      |> Map.new()

    new_traces
  end

  # 1. Both ends blocked
  # 2. Vertical end open
  # 3. Horizontal end open
  # 4. Both ends open
  defp find_trace(top, left, bottom, right)

  defp find_trace(top, left, _, _)
       when top in [nil, "#", "L", "J", "-"] and left in [nil, "#", "7", "J", "|"],
       do: "F"

  defp find_trace(top, left, _, _)
       when top in [] and left in [],
       do: "F"

  defp find_trace(top, left, _, _)
       when top in ["7", "F"] and left in ["F", "L"],
       do: "J"

  defp find_trace(top, _, _, right)
       when top in [nil, "#", "L", "J", "-"] and right in [nil, "#", "F", "L", "|"],
       do: "7"

  defp find_trace(top, _, _, right)
       when top in ["7", "F"] and right in ["J", "7"],
       do: "L"

  defp find_trace(_, left, bottom, _)
       when bottom in [nil, "#", "F", "7", "-"] and left in [nil, "#", "7", "J", "|"],
       do: "L"

  defp find_trace(_, left, bottom, _)
       when bottom in ["L", "J"] and left in ["F", "L"],
       do: "7"

  defp find_trace(_, _, bottom, right)
       when bottom in [nil, "#", "F", "7", "-"] and right in [nil, "#", "F", "L", "|"],
       do: "J"

  defp find_trace(_, _, bottom, right)
       when bottom in ["L", "J"] and right in ["J", "7"],
       do: "F"

  defp find_trace(top, _, bottom, _) when top in ["F", "7", "|"] and bottom in ["L", "J", "|"],
    do: "|"

  defp find_trace(_, left, _, right) when left in ["F", "L", "-"] and right in ["J", "7", "-"],
    do: "-"

  defp find_trace(_, left, _, right) when left in ["|", "J", "7"] and right in ["-", "7", "J"],
    do: "F"

  defp find_trace(_, _, _, _), do: "."

  defp print_grid(grid, m) do
    for i <- 0..(m - 1) do
      grid
      |> Enum.filter(fn {{r, _}, _} -> r == i end)
      |> Enum.sort_by(fn {{_, c}, _} -> c end)
      |> Enum.map(&elem(&1, 1))
      |> Enum.join("")
    end
    |> Enum.join("\n")
    |> IO.puts()
  end
end
