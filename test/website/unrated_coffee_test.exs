defmodule Website.UnratedCoffeeTest do
  use ExUnit.Case, async: true
  import Phoenix.LiveViewTest, only: [render_component: 2]

  alias Website.{Component, NowPage, RootLayout}

  defp render(rendered), do: rendered |> Phoenix.HTML.Safe.to_iodata() |> IO.iodata_to_binary()

  defp count(html, glyph), do: html |> String.graphemes() |> Enum.count(&(&1 == glyph))

  describe "rating_display/1" do
    test "shows an Unrated label and no stars when the rating is nil" do
      html = render_component(&Component.rating_display/1, rating: nil)

      assert html =~ "Unrated"
      assert count(html, "★") == 0
      assert count(html, "☆") == 0
    end

    test "shows filled and empty stars for a rating" do
      html = render_component(&Component.rating_display/1, rating: 5)

      refute html =~ "Unrated"
      assert count(html, "★") == 5
      assert count(html, "☆") == 2
    end
  end

  describe "now page" do
    defp now_html(coffee) do
      render(NowPage.template(%{data: %{"now" => %{"sections" => [], "open_questions" => []}}, posts: [coffee]}))
    end

    test "labels the latest coffee Unrated when it has no rating" do
      html = now_html(%{categories: "coffee", date: ~D[2026-12-08], title: "Abana", permalink: "/coffee/x", roaster: "Loquat"})

      assert html =~ "Unrated"
    end

    test "shows stars for a rated latest coffee" do
      html = now_html(%{categories: "coffee", date: ~D[2026-12-08], title: "Abana", permalink: "/coffee/x", roaster: "Loquat", rating: 6})

      refute html =~ "Unrated"
      assert count(html, "★") == 6
    end
  end

  describe "review_schema/1" do
    test "omits reviewRating for an unrated review" do
      schema = %{title: "Abana", date: ~D[2026-12-08], permalink: "/coffee/x"} |> RootLayout.review_schema() |> Jason.decode!()

      refute Map.has_key?(schema, "reviewRating")
    end

    test "includes reviewRating for a rated review" do
      schema = %{title: "Abana", date: ~D[2026-12-08], permalink: "/coffee/x", rating: 6} |> RootLayout.review_schema() |> Jason.decode!()

      assert schema["reviewRating"]["ratingValue"] == 6
    end
  end
end
