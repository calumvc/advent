
defmodule Ship do
  def label(x) do
    iterate(String.graphemes(x), 1)
  end

  defp iterate(x, acc) do
    if is_valid(x, acc) do
      acc
    else
      iterate(x, acc + 1)
    end
  end

  defp is_valid(s, acc) do
    s
    |> Enum.with_index()
    |> Enum.group_by(fn {_c, i} -> rem(i, acc) end, fn {c, _i} -> c end)
    |> Map.values
    |> Enum.all?(fn l -> 
      Enum.all?(l, fn x -> 
        Enum.all?(l, fn other -> 
          x == other or x == "?" or other == "?" end)
        end)
      end)
  end
end

File.read!("puzzle")
|> String.split("\n", trim: true)
|> Enum.join()
|> Ship.label()
|> IO.puts

# 6205 too low
# 7244 too low
# 4045 too high
