# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.3.0/catalog_0.3.0_darwin_arm64.tar.gz"
      sha256 "9d495a50ffe216abdd22c84b4186792b59ae5e2bbbf0187c83be919140e66ca4"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.3.0/catalog_0.3.0_darwin_amd64.tar.gz"
      sha256 "489f2043c77e5d080c91972947773e684cd409756d509759a29208ac259a75e3"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.3.0/catalog_0.3.0_linux_arm64.tar.gz"
      sha256 "cd347a7d4a2df472b213d8e37ebd54827fc7df9e07e1bded28b020ad73ad7d2d"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.3.0/catalog_0.3.0_linux_amd64.tar.gz"
      sha256 "68de7635d78b48ca5a69b0d0a79fd5ca1a4bb3a5ca619b6bd21088a1cccb057b"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
