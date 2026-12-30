# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.1/catalog_0.7.1_darwin_arm64.tar.gz"
      sha256 "25d632309e7d02bcd13d3b58c483b45981ab0f01e3ca979670793d75d7ec5b55"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.1/catalog_0.7.1_darwin_amd64.tar.gz"
      sha256 "d2df65a93689574ac2d6b5a991b7c787974babaff0412604a37084604a133a46"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.1/catalog_0.7.1_linux_arm64.tar.gz"
      sha256 "978af2887cd967d9ec98e31dbeb22881434c027e6b2d204d20bc76a3b4ae3e2e"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.1/catalog_0.7.1_linux_amd64.tar.gz"
      sha256 "6e66d0792655da24f6f9bb765c58b71fa3f0b4aed7470b720624a435cd9b1785"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
