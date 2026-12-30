# Written by Catalog's TUI release workflow; changes here are overwritten.
class Catalog < Formula
  desc "Terminal app for Catalog, the project tool"
  homepage "https://catalog.catsonkeyboards.se"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.0/catalog_0.7.0_darwin_arm64.tar.gz"
      sha256 "bdb3cf35b748b0dd30e62c9a91c95e090b090091a6c63c3b0cb12271537e211b"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.0/catalog_0.7.0_darwin_amd64.tar.gz"
      sha256 "1179b3c781eb1ed06b5b7637674472cd0eaa39b7c4b27733b1da32a57c0a99b2"
    end
  end

  on_linux do
    on_arm do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.0/catalog_0.7.0_linux_arm64.tar.gz"
      sha256 "a5bde97bbbbe39d51849083521ae48a726bd77324d823c8f8f5f703d9ad83cab"
    end
    on_intel do
      url "https://catalog.catsonkeyboards.se/downloads/tui/0.7.0/catalog_0.7.0_linux_amd64.tar.gz"
      sha256 "8301a3cbdfe24aa920050a1dcaabaf199426a7de7823b51d13230ccf50fea53a"
    end
  end

  def install
    bin.install "catalog"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catalog version")
  end
end
