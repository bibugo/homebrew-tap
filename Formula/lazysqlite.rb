class Lazysqlite < Formula
  desc "Lightweight, fast, read-only terminal SQLite browser built with Rust"
  homepage "https://github.com/bibugo/sqlite-tui"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-arm64.tar.gz"
      sha256 "1167e4f1b5bc29748e4a889421773f1daded3ee1e6956c65d97774979ff4044e"
    else
      url "https://github.com/bibugo/sqlite-tui/releases/download/v0.1.2/lazysqlite-macos-x86_64.tar.gz"
      sha256 "f20c641acf3e2e2e163848390403057117cf1dfb9d98dedb66eea32cd6b5040f"
    end
  end

  def install
    bin.install "lzsql"
  end

  test do
    assert_match "lzsql", shell_output("#{bin}/lzsql --version")
  end
end
