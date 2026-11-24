class Lazydb < Formula
  desc "A keyboard-first terminal database IDE"
  homepage "https://github.com/yelog/lazydb"
  version "0.3.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/yelog/lazydb/releases/download/v0.3.5/lazydb_0.3.5_x86_64-apple-darwin.tar.xz"
      sha256 "140d86a5df7952274eac0bf5b0953dc0bbc5041fca1c1552888bcbcbd4629c10"
    else
      url "https://github.com/yelog/lazydb/releases/download/v0.3.5/lazydb_0.3.5_aarch64-apple-darwin.tar.xz"
      sha256 "f04d9af7276870b16f38d6d109a01a1dce0e48fd146a3a7e8583a22f2d4d430b"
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
