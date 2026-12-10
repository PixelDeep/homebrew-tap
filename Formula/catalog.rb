# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.4.0/catalog_0.4.0_darwin_arm64.tar.gz"
      sha256 "5ca8a46a5e50dcf004878f005aaa0400be1599da9ed38c3d53d2f4b55338103f"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.4.0/catalog_0.4.0_darwin_amd64.tar.gz"
      sha256 "2cd80315cacf56032571694fd6c4b7a55081e90b764f1d7d0fc942599a1aeb48"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.4.0/catalog_0.4.0_linux_arm64.tar.gz"
      sha256 "7b2bab64e31ee30e727a768215c61d69f1960b62f2a6b8a02f8c3cd994e03edc"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.4.0/catalog_0.4.0_linux_amd64.tar.gz"
      sha256 "8eb1e4c1a7cab043e7d3bb9f6f1729283f13d31c1db467e68999d93eb550f743"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
