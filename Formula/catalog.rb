# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.0/catalog_0.5.0_darwin_arm64.tar.gz"
      sha256 "14b186e84ccce9d631e0c697e011ec7684b5b4b225f594527999708347c8ccbc"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.0/catalog_0.5.0_darwin_amd64.tar.gz"
      sha256 "81fff47db1e9a7bfae7b253aab21be067adf0321f41d11093765b179eb0e48c7"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.0/catalog_0.5.0_linux_arm64.tar.gz"
      sha256 "f88038d767725266e8379142dca90ca6265e9321bdec2ac455afd4668c3da8cc"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.0/catalog_0.5.0_linux_amd64.tar.gz"
      sha256 "3f69aa8c9be6123ad85a1fcdf7f5e49d9f34aa448a9393daa326d5d579721f9e"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
