defmodule Website.CoffeeLayout do
  use Tableau.Layout, layout: Website.RootLayout
  use Phoenix.Component
  import Website.Component

  def template(assigns) do
    ~H"""
    <article class="flex gap-x-5">
      <div class="not-prose flex flex-col gap-y-2 min-w-[250px] max-w-[250px]">
        <.cover
          src={@page[:image]}
          alt={"Cover image for #{@page[:title]}"}
          label={@page[:roaster]}
          class={"object-cover border-2 border-ink block #{if @page[:type] == "album", do: "aspect-square", else: "aspect-[2/3]"}"}
        />
        <div class="gap-x-2 items-center">
          <div class="text-[0.8rem] text-muted font-semibold uppercase tracking-[0.07em]">
            <strong>Roaster:</strong> <%= @page[:roaster] %>
          </div>
          <div class="text-[0.8rem] text-muted font-semibold uppercase tracking-[0.07em]">
            <strong>Process:</strong> <%= @page[:process] %>
          </div>
          <div class="text-[0.8rem] text-muted font-semibold uppercase tracking-[0.07em]">
            <strong>Roast Level:</strong> <%= @page[:roast_level] %>
          </div>
          <div class="text-[0.8rem] text-muted font-semibold uppercase tracking-[0.07em]">
            <strong>Region:</strong> <%= @page[:region] %>
          </div>
          <div class="text-[0.8rem] text-muted font-semibold uppercase tracking-[0.07em]">
            <a href={@page[:link]}>Link</a>
          </div>
        </div>
      </div>

      <div class="prose prose-measure text-base">
        <%= {:safe, render(@inner_content)} %>
        <.brew_recipes recipes={@page[:recipes] || []} />
        <.rating_display rating={@page[:rating]} />
        <div class="mt-3">
          <div data-peepmetrics-cheers></div>
          <script src="https://peepmetrics.com/cheers.js" data-token="izRiEhBmlc9R0YIFUHqa9" async>
          </script>
        </div>
      </div>
    </article>
    """
  end
end
