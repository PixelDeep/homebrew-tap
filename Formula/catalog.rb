# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.6.0/catalog_0.6.0_darwin_arm64.tar.gz"
      sha256 "0beda4762bc53d4ec0f6c17313c81fb7c4b1ae3f50d86233c2a374a8f8a4eccc"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.6.0/catalog_0.6.0_darwin_amd64.tar.gz"
      sha256 "a81891f3c11130c04748524fc89b707b4ee85ea2d53b523f4fe75d1d51f39509"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.6.0/catalog_0.6.0_linux_arm64.tar.gz"
      sha256 "ff2efb289941506b3c856b1f20c6d16bf351d8ca539d3104c50c9bc36a7a716f"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.6.0/catalog_0.6.0_linux_amd64.tar.gz"
      sha256 "f6fd5cae8cfa52c093ab17bf56e8733b081dd137e5a0e0243749b9fe4789b80f"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
