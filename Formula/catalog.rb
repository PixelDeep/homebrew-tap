# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.1.0/catalog_0.1.0_darwin_arm64.tar.gz"
      sha256 "2c4b07ef53fb6d166eea59544f37a62f67e04fa033e7ceef0eaea3a0718ec17f"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.1.0/catalog_0.1.0_darwin_amd64.tar.gz"
      sha256 "ae381c663c589a8e13dd24edab29a4da3dc03542c2b94b5909ffb0d96adac19c"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.1.0/catalog_0.1.0_linux_arm64.tar.gz"
      sha256 "2653fc078f2a6f8bb5d8d0cb5046e452f626a391362bedeb4870306bba0b2e46"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.1.0/catalog_0.1.0_linux_amd64.tar.gz"
      sha256 "b71a44dbea95b14679c7149f1bf14b03da555e563bf5d3af12591cb79df3535c"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
