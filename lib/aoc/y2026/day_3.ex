defmodule AOC.Y2026.Day3 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 3

  # Assumed to be top right, bottom right, bottom left
  @directions [{0, 1}, {1, 1}, {1, 0}]
  @rotations [{-1, -1}, {-2, 0}, {-1, 1}]

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
    |> Data.parse_as_grid()
  end

  @impl true
  def part_one({grid, m, n}, _opts) do
    grid
    |> Enum.reject(&(elem(&1, 1) == "."))
    |> Enum.sum_by(fn {{r, c}, _} ->
      max_move = max(0, min(m - r, n - c))

      1..max_move
      |> Enum.count(fn move ->
        @directions
        |> Enum.map(fn {dr, dc} -> {r + dr * move, c + dc * move} end)
        |> Enum.all?(fn {nr, nc} -> tree?(nr, nc, grid) end)
      end)
    end)
  end

  @impl true
  def part_two({grid, _, n}, _opts) do
    grid
    |> Enum.reject(&(elem(&1, 1) == "."))
    |> Enum.sum_by(fn {{r, c}, _} ->
      1..(n - c)
      |> Enum.sum_by(fn move ->
        0..(move - 1)
        |> Enum.count(fn rotation ->
          @directions
          |> Enum.zip(@rotations)
          |> Enum.map(fn {{dr, dc}, {rr, cr}} ->
            {r + dr * move + rotation * rr, c + dc * move + rotation * cr}
          end)
          |> Enum.all?(fn {nr, nc} -> tree?(nr, nc, grid) end)
        end)
      end)
    end)
  end

  defp tree?(r, c, grid), do: grid[{r, c}] == "#"
end
