defmodule Blog do
  def og_image_url(permalink) do
    file = Tableau.OgExtension.file_name(permalink)

    Path.join("https://blogogimages.s3.us-east-005.backblazeb2.com/og", file)
  end

  def markdownify(markdown) do
    MDEx.to_html!(markdown)
  end

  def array_to_sentence_string([node]) do
    "and " <> node
  end

  def array_to_sentence_string([node | rest]) do
    node <> ", " <> array_to_sentence_string(rest)
  end

  def reading_time(content) do
    words = content |> String.split(" ") |> Enum.count()

    mins =
      if words < 360 do
        1
      else
        words / 180
      end
      |> Kernel./(2)
      |> ceil()

    mins
  end

  def slugify(str) do
    str |> String.replace(" ", "-") |> String.downcase()
  end
end
