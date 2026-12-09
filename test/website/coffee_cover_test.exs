defmodule Website.CoffeeCoverTest do
  use ExUnit.Case, async: true
  import Phoenix.LiveViewTest, only: [render_component: 2, rendered_to_string: 1]

  alias Website.{CoffeeGridPage, Component}

  defp render(rendered), do: rendered_to_string(rendered)

  @imageless %{categories: "coffee", date: ~D[2026-10-06], title: "Jhoan Vergara Pink Bourbon", permalink: "/coffee/x", roaster: "Kafiex"}
  @imaged Map.put(@imageless, :image, "/images/coffee/x.webp")

  describe "cover/1" do
    test "renders a labelled placeholder instead of an img when there is no image" do
      html = render_component(&Component.cover/1, src: nil, alt: "Cover", label: "Kafiex", class: "h-10")

      refute html =~ "<img"
      assert html =~ "Kafiex"
      assert html =~ ~s(aria-label="Cover")
    end

    test "renders the image when there is one" do
      html = render_component(&Component.cover/1, src: "/images/coffee/x.webp", alt: "Cover", label: "Kafiex", class: "h-10")

      assert html =~ ~s(<img src="/images/coffee/x.webp")
    end
  end

  test "grid page shows a placeholder for a coffee with no image" do
    html = render(CoffeeGridPage.template(%{posts: [@imageless, @imaged]}))

    assert length(Regex.scan(~r/<img/, html)) == 1
    assert html =~ "Kafiex"
  end
end
