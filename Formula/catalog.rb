# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.2.0/catalog_0.2.0_darwin_arm64.tar.gz"
      sha256 "be4c029ce5ef9874aaf3bba483248426846ffdd07998da5ad3fa02d067a30bd1"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.2.0/catalog_0.2.0_darwin_amd64.tar.gz"
      sha256 "07d9775e20b29441b9af93e52849ff9ded1f2929d1e9d0f2de4ce32bb542e4f9"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.2.0/catalog_0.2.0_linux_arm64.tar.gz"
      sha256 "70675eb0ef97519f2a16e1b37cf18489f7af406becaadcf1ce8200284ccbce70"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.2.0/catalog_0.2.0_linux_amd64.tar.gz"
      sha256 "0d4e6ac922c3ffdecba922483ef33ce29628fd5e51fbcebdb7a0b5c3083fa408"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
