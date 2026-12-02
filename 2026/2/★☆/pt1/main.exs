
defmodule Rain do
  @seq String.graphemes("roygbv")

  def rainbow([x | xs], acc) do
    res = rainbow(xs, acc)
    {l, n} = res
    a = Enum.find_index(@seq, fn c -> c == l end)
    b = Enum.find_index(@seq, fn c -> c == x end)

    distance = 
      if a == b do
        6
      else
        if b > a do
          b - a
        else
          6 - a + b
        end
      end
      {x, n + distance}
  end

  def rainbow(_, acc), do: {"r", acc}
end

dist = 
  File.read!("puzzle")
  |> String.trim()
  |> String.graphemes()
  |> Enum.reverse()
  |> Rain.rainbow(0)

IO.inspect dist
