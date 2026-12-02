class Lazydb < Formula
  desc "A keyboard-first terminal database IDE"
  homepage "https://github.com/yelog/lazydb"
  version "0.3.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/yelog/lazydb/releases/download/v0.3.6/lazydb_0.3.6_x86_64-apple-darwin.tar.xz"
      sha256 "1c9ccaec1bdc6f09e2d7dc3fd60addf083784151e08318c005541886a89f574d"
    else
      url "https://github.com/yelog/lazydb/releases/download/v0.3.6/lazydb_0.3.6_aarch64-apple-darwin.tar.xz"
      sha256 "51ec2bd83942b623262956f5a44807d605992054dfb128af45a0e8e94fc621cb"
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
