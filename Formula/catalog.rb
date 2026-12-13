# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.1/catalog_0.5.1_darwin_arm64.tar.gz"
      sha256 "7a085b68f63c45e40eb1bd62721937f91d9a7fd76f65bcb60403df12303d364d"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.1/catalog_0.5.1_darwin_amd64.tar.gz"
      sha256 "3cee981710398c4cc51f5eedc363aecb86127b702636a9c456acf7d836425b72"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.1/catalog_0.5.1_linux_arm64.tar.gz"
      sha256 "d53ae9a5bc5b33e53be03a4efc8bc0ab33313df06f9e25fa578c727f518d1e05"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.5.1/catalog_0.5.1_linux_amd64.tar.gz"
      sha256 "99a9587364a7ad414425380f5af3677f5be5635b61c4e9e6845e4c4045733dae"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
