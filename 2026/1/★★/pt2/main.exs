
list = 
  File.read!("puzzle")
  |> String.split("\n", trim: true)

defmodule Lists do
  def common([], m), do: m
  def common([x | xs], m) do
    m = if Map.has_key?(m, x) do
      Map.put(m, x, Map.get(m, x) + 1)
    else
      Map.put(m, x, 1)
    end
    common(xs, m)
  end
end
    
m = Lists.common(list, %{})
# IO.inspect m

top3 = 
  m
  |> Enum.sort_by(fn {_k, v} -> v end, :asc)
  |> Enum.take(3)

[{a, _}, {b, _}, {c, _}] = top3

a = String.to_integer(a)
b = String.to_integer(b)
c = String.to_integer(c)

result = a * b * c

IO.puts result
