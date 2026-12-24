class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.1/lazysqlite-macos-arm64.tar.gz"
      sha256 "76e7921312530df6efc6e0578803c321ee12ad3c464c564257e7cad7206058a4"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.1/lazysqlite-macos-x86_64.tar.gz"
      sha256 "21e6dce2a3b6f057216e18594c28f6db03a1543458fc9da0f0e536409fb0c8e0"
    end
  end

  def install
    bin.install "lazysqlite"
  end

  test do
    assert_match "lazysqlite", shell_output("#{bin}/lazysqlite --version")
  end
end
