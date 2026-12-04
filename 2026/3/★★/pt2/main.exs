
defmodule Read do
  def trees([], map, _), do: map
  def trees([l | rest], map, acc) do
    larr = String.graphemes(l)
    map = treeline(Enum.reverse(larr), map, acc)

    trees(rest, map, acc + 1)
  end

  def treeline([x], map, acc) do
    if x == "#", do: Map.put(map, {acc, 0}, :a), else: map
  end

  def treeline([x | xs], map, acc) do
    map = if x == "#", do: Map.put(map, {acc, length(xs)}, :a), else: map
    treeline(xs, map, acc)
  end
end

defmodule Trees do
  def treeteration(map) do
    mlist = Map.to_list(map)

    treeteration(mlist, map, 0)
  end

  def treeteration([], _, acc), do: acc

  def treeteration([point | rest], map, acc) do
    squares = Enum.reduce(rest, 0, fn other, local_acc -> 
      if check_square(point, other, map), do: local_acc + 1, else: local_acc
    end)

    treeteration(rest, map, acc + squares)
  end

  def check_square(p1, p2, map) do
    {{x1, y1}, _} = p1
    {{x2, y2}, _} = p2

    if rem(x1 + x2 + y1 + y2, 2) != 0 do
      false
    else

      cx = (x1 + x2) / 2
      cy = (y1 + y2) / 2

      vx = cx - x1
      vy = cy - y1

      bx = trunc(cx + vy)
      by = trunc(cy - vx)
      cx = trunc(cx - vy)
      cy = trunc(cy + vx)

      Map.has_key?(map, {bx, by}) and Map.has_key?(map, {cx, cy})
    end
  end
end

File.read!("puzzle")
|> String.split("\n", trim: true)
|> Read.trees(%{}, 0)
|> Trees.treeteration()
|> div(2)
|> IO.puts

# 2483 too high
# 1353
