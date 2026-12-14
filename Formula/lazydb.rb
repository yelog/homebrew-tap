class Lazydb < Formula
  desc "A keyboard-first terminal database IDE"
  homepage "https://github.com/yelog/lazydb"
  version "0.3.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/yelog/lazydb/releases/download/v0.3.7/lazydb_0.3.7_x86_64-apple-darwin.tar.xz"
      sha256 "698a642a853b508917543d916e195e827fda9d69235a9fa61d2f3e11665d1bd0"
    else
      url "https://github.com/yelog/lazydb/releases/download/v0.3.7/lazydb_0.3.7_aarch64-apple-darwin.tar.xz"
      sha256 "0105a4a5f68bc2ce7b9cdcbda0c53c67c28dc240bf780015f61dfa1bf1b3ff76"
    end
  end

  def install
    bin.install "lazydb"
  end

  def caveats
    <<~EOS
      To configure LazyDB for Claude Code, Codex, or OpenCode, run:
        lazydb mcp setup
      from inside your project.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazydb version --json")
  end
end
