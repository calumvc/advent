
defmodule Ship do
  def label(x) do
    IO.puts x
    print_length(String.graphemes(x), String.graphemes(x), "")
  end

  def print_length([], _, pat), do: String.length(pat)
  def print_length([x | xs], w, pat) do
    if is_valid(w, pat) == true do
      String.length(pat)
    else
      if x == "?" do
        ["r", "o", "y", "g", "b", "v"]
        |> Enum.map(fn c -> print_length(xs, w, pat <> c) end)
        |> Enum.reject(fn x -> x == 0 end)
        |> Enum.min(fn -> 0 end)
      else
        print_length(xs, w, pat <> x)
      end
    end
  end

  def is_valid(_, ""), do: false
  def is_valid(s, pat) do
    len = String.length(pat)
    slen = length(s)

    new_s = String.duplicate(pat, div(slen, len)) 
    old_s = Enum.join(s)

    new_s = new_s <> String.slice(pat, 0, String.length(old_s) - String.length(new_s))

    new_s = String.graphemes(new_s)
    old_s = String.graphemes(old_s)

    Enum.zip(old_s, new_s)
    |> Enum.all?(fn {a, b} -> a == b or a == "?" end)
  end
end

File.read!("puzz")
|> String.split("\n", trim: true)
|> Enum.join()
|> Ship.label()
|> IO.puts

# 6205 too low
# 7244 too low
# 4045 too high
