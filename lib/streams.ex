defmodule StreamStuff do

    defp filtered_lines!(path) do
        path
        |> File.stream!()
        |> Stream.map(&String.trim_trailing(&1, "\n"))
    end

    def lines_lengths!(path) do
        path
        |> filtered_lines!()
        |> Enum.map(&String.length/1)
    end

    def longest_line_length!(path) do
        path
        |> filtered_lines!()
        |> Stream.map(&String.length/1)
        |> Enum.max()
    end

    def longest_line!(path) do
        path
        |> filtered_lines!()
        |> Enum.max_by(&String.length/1)
    end

    defp words_per_line(line) do
        length(String.split(line))
    end

    def words_per_line!(path) do
        path
        |> filtered_lines!()
        |> Stream.map(&words_per_line/1)
    end

end
