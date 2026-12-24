class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-arm64.tar.gz"
      sha256 "a9ddba340286ed8c463a895a8e0ae038f238c37d05e6edd8bb75b961bb0f1d0a"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-x86_64.tar.gz"
      sha256 "58e368b058abab3b5d3b777248517a60add19b95a3831d9ad9b6e8e9c3b2f5d3"
    end
  end

  def install
    bin.install "lzsql"
  end

  test do
    assert_match "lzsql", shell_output("#{bin}/lzsql --version")
  end
end
