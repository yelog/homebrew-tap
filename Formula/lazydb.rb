class Lazydb < Formula
  desc "A keyboard-first terminal database IDE"
  homepage "https://github.com/yelog/lazydb"
  version "0.3.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/yelog/lazydb/releases/download/v0.3.8/lazydb_0.3.8_x86_64-apple-darwin.tar.xz"
      sha256 "dd1b9cc9176a5f03930374f4575fdfa4eaec123bc914f2ab6fbf4a61f3aca9f7"
    else
      url "https://github.com/yelog/lazydb/releases/download/v0.3.8/lazydb_0.3.8_aarch64-apple-darwin.tar.xz"
      sha256 "1b2b6ff49092cd4f97b7a6e05889bcf0b20a80f000db88293a40de6af211d10c"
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
