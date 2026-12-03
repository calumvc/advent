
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

  def common([], m), do: m
  def common([x | xs], m) do
    m = if Map.has_key?(m, x) do
      Map.put(m, x, Map.get(m, x) + 1)
    else
      Map.put(m, x, 1)
    end
    common(xs, m)
  end

  def concatroy(a) do
    rs = a["r"]
    os = a["o"]
    ys = a["y"]
    gs = a["g"]
    bs = a["b"]
    vs = a["v"]

    create("r", rs) <> 
      create("v", vs) <>
      create("b", bs) <>
      create("g", gs) <>
      create("y", ys) <>
      create("o", os)
  end

  def create(_, 0), do: ""
  def create(_, nil), do: ""
  def create(l, n) do
    l <> create(l, n - 1)
  end


end

dist = 
  File.read!("puzzle")
  |> String.trim()
  |> String.graphemes()
  |> Enum.reverse()
  |> Rain.common(%{})
  |> Rain.concatroy()
  |> String.graphemes()
  |> Enum.reverse()
  |> Rain.rainbow(0)
  |> elem(1)

IO.inspect dist
