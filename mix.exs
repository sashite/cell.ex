defmodule Sashite.Cell.MixProject do
  use Mix.Project

  @version "3.1.0"
  @source_url "https://github.com/sashite/cell.ex"

  def project do
    [
      app: :sashite_cell,
      version: @version,
      elixir: "~> 1.16",
      start_permanent: Mix.env() == :prod,
      description: description(),
      package: package(),
      deps: deps(),
      dialyzer: [plt_local_path: "priv/plts"],

      # Documentation
      name: "Sashite.Cell",
      source_url: @source_url,
      homepage_url: "https://sashite.dev/specs/cell/",
      docs: [
        main: "readme",
        source_ref: "v#{@version}",
        extras: ["README.md", "CHANGELOG.md", "LICENSE"]
      ]
    ]
  end

  def application do
    []
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.31", only: :dev, runtime: false}
    ]
  end

  defp description do
    """
    CELL (Coordinate Encoding for Layered Locations) implementation for Elixir.
    Provides a standardized ASCII format for encoding protocol-level Location
    identifiers on multi-dimensional Boards.
    """
  end

  defp package do
    [
      name: "sashite_cell",
      files: ~w(lib .formatter.exs mix.exs README.md CHANGELOG.md LICENSE),
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => @source_url,
        "Specification" => "https://sashite.dev/specs/cell/1.0.0/",
        "Documentation" => "https://hexdocs.pm/sashite_cell"
      },
      maintainers: ["Cyril Kato"]
    ]
  end
end
