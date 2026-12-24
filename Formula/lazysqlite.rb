class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-arm64.tar.gz"
      sha256 "ee4dc4519edac7e176e08b82f73d48ffefdf1e86029d532746b92b46faf33a9c"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-x86_64.tar.gz"
      sha256 "8450c97be9a53a5b6e8d4f08e829a285ec3150a099b4c81c071e9c70999902eb"
    end
  end

  def install
    bin.install "lzsql"
  end

  test do
    assert_match "lzsql", shell_output("#{bin}/lzsql --version")
  end
end
