class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.2.0/lazysqlite-macos-arm64.tar.gz"
      sha256 "c77bcc15c8ef7e49cd2c15c59f91281d9903412331e7f8bcd4b83ab98f92e98d"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.2.0/lazysqlite-macos-x86_64.tar.gz"
      sha256 "aa4904d6e34ec910fd31582f2a9c69d4270dc06e761cff70c7effe4f51a7e656"
    end
  end

  def install
    bin.install "lzsql"
  end

  test do
    assert_match "lzsql", shell_output("#{bin}/lzsql --version")
  end
end
