
defmodule Button do
  @type variant :: nil | :add | :mul | :div | :rpl | :oct | :bks

  defstruct variant: nil, value: 0, value2: 0

  defp press(button, n) do
    cond do
      button.variant == :add -> 
        String.to_integer(Integer.to_string(n) <> Integer.to_string(button.value))

      button.variant == :mul -> 
        n * button.value

      button.variant == :div -> 
        div(n, button.value)

      button.variant == :rpl -> 
        Enum.map(String.graphemes(Integer.to_string(n)), fn i ->
          if String.to_integer(i) == button.value, do: button.value2, else: String.to_integer(i) end)
            |> Enum.join()
            |> String.to_integer()

      button.variant == :oct -> 
        String.to_integer(Integer.to_string(n, 8))

      button.variant == :bks -> 
        case Integer.parse((String.slice(Integer.to_string(n), 0..-2//1))) do
          {x, _} -> x
          :error -> 0
        end
    end
  end

  def press_all(n, buttons) do
    Enum.map(buttons, fn b -> press(b, n) end)
  end
end

defmodule Mike do
  def start(x) do
    buttons = register_buttons(x)
    Button.press_all(0, buttons)
    |> search(buttons, [], [])
  end

  defp register_buttons(buttons) do
    buttons = String.split(buttons, " ")

    Enum.map(buttons, fn b -> b
      |> String.trim_leading("[")
      |> String.trim_trailing("]")
      |> then(fn b ->
        first = String.at(b, 0)
        second = String.at(b, 1)
        fourth = String.at(b, 3)

        cond do
          second == "-" -> %Button{ variant: :rpl, value: String.to_integer(first), value2: String.to_integer(fourth) }

          match?({_, ""}, Integer.parse(first)) -> 
            %Button{ variant: :add, value: String.to_integer(first) }

          first == "*" -> 
            %Button{ variant: :mul, value: String.to_integer(second) }

          first == "/" ->
            %Button{ variant: :div, value: String.to_integer(second) }

          first == "o" -> 
            %Button{ variant: :oct }

          first == "b" -> 
            %Button{ variant: :bks }
        end
      end)
    end)
  end

  defp search([], _buttons, _all_n, done), do: Enum.sum(done) |> IO.puts()

  defp search([n | rest], buttons, nexttons, done) do
    rest = (rest ++ nexttons |> Enum.uniq() |> Enum.filter(fn num -> num < 10000 and num not in done end))
    search(rest, buttons, (Button.press_all(n, buttons)), done ++ [n])
  end
end

File.read!("puzzle")
|> String.trim_trailing()
|> Mike.start()
