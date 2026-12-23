class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.0/lazysqlite-macos-arm64.tar.gz"
      sha256 "2e20dd703e4c398b506e61f3582078be04b7669a5f72e691768e65e21a8b9d0e"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.0/lazysqlite-macos-x86_64.tar.gz"
      sha256 "c829643e27be507ffa3eb73cb2768d925b9797a0b457e0248899d25d465cc327"
    end
  end

  def install
    bin.install "lazysqlite"
  end

  test do
    assert_match "lazysqlite", shell_output("#{bin}/lazysqlite --version")
  end
end
