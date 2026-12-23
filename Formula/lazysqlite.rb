class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.0/lazysqlite-macos-arm64.tar.gz"
      sha256 "c53f630fcff583068f7136ad39ba632b7d2c60f1f0fb7dd13da6b8e3859b7489"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.0/lazysqlite-macos-x86_64.tar.gz"
      sha256 "4405c3a2c3d7f85bddcda74fe58f7dce5f642b0d15ac92b76d14d27cd854150a"
    end
  end

  def install
    bin.install "lazysqlite"
  end

  test do
    assert_match "lazysqlite", shell_output("#{bin}/lazysqlite --version")
  end
end
