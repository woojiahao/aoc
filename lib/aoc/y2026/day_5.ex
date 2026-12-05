defmodule AOC.Y2026.Day5 do
  @moduledoc false

  use AOC.Solution, year: 2026, day: 5

  @impl true
  def load_data(data, _opts) do
    data
    |> String.split("\n")
    |> hd()
    |> String.split(" ")
    |> Enum.map(fn v ->
      case v do
        "[bksp]" ->
          &bksp/1

        "[oct]" ->
          &oct/1

        <<"[*", multiplier::binary-size(byte_size(v) - 3), "]">> ->
          multiply(String.to_integer(multiplier))

        <<"[/", divisor::binary-size(byte_size(v) - 3), "]">> ->
          divide(String.to_integer(divisor))

        <<"[", button::binary-size(byte_size(v) - 2), "]">> ->
          if String.contains?(button, "->") do
            [left, right] = button |> String.split("->") |> Enum.map(&String.to_integer/1)
            replace(left, right)
          else
            append(String.to_integer(button))
          end
      end
    end)
  end

  @impl true
  def part_one(buttons, _opts) do
    press(buttons)
    |> Enum.uniq()
    |> Enum.sum()
  end

  @impl true
  def part_two(buttons, _opts) do
    unlimited_press(buttons)
    |> Enum.map(fn digits ->
      digits
      |> Enum.join()
      |> String.to_integer()
    end)
    |> Enum.uniq()
    |> Enum.sum()
  end

  defp press(buttons, current \\ [0], times \\ 3)
  defp press(_, current, 0), do: [current |> Enum.join() |> String.to_integer()]

  defp press(buttons, current, times) do
    Enum.flat_map(buttons, fn button ->
      press(buttons, button.(current), times - 1)
    end)
  end

  defp unlimited_press(buttons, queue \\ [[0]], visited \\ MapSet.new([[0]]))

  defp unlimited_press(_, [], visited), do: visited

  defp unlimited_press(buttons, [current | queue], visited) do
    {queue, visited} =
      Enum.reduce(buttons, {queue, visited}, fn button, {queue, visited} ->
        next = button.(current)
        valid? = next |> Enum.join() |> String.to_integer() <= 9999

        if valid? and not MapSet.member?(visited, next) do
          {queue ++ [next], MapSet.put(visited, next)}
        else
          {queue, visited}
        end
      end)

    unlimited_press(buttons, queue, visited)
  end

  defp bksp([_]), do: [0]
  defp bksp(s), do: s |> Enum.reverse() |> tl() |> Enum.reverse()

  defp oct(s),
    do:
      s
      |> Enum.join()
      |> String.to_integer()
      |> Integer.to_string(8)
      |> String.graphemes()
      |> Enum.map(&String.to_integer/1)

  defp multiply(m) do
    fn s ->
      s
      |> Enum.join()
      |> String.to_integer()
      |> Kernel.*(m)
      |> Integer.to_string()
      |> String.graphemes()
      |> Enum.map(&String.to_integer/1)
    end
  end

  defp divide(d) do
    fn s ->
      s
      |> Enum.join()
      |> String.to_integer()
      |> Kernel./(d)
      |> Float.floor()
      |> trunc()
      |> Integer.to_string()
      |> String.graphemes()
      |> Enum.map(&String.to_integer/1)
    end
  end

  defp append(ch) do
    fn s -> s ++ [ch] end
  end

  def replace(from, to) do
    fn s ->
      Enum.map(s, fn
        ^from -> to
        ch -> ch
      end)
    end
  end
end
