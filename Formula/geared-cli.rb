class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "5d4f037b15bb880eceda14bb65552b187fa7a9c78705f00a402c364c5c1a17d6"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "5c7c3c23fa44f37b632f572cabda7c1ac26c41418c342fffd8be7b0e0140554e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b58e8340a7036930ae75a5e3a257388fba412c21372a5277a55d4b3631ad5eda"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac73fe69e9035d1562aa67c93fed4ed57f898ca2875e1f0d0c3c4ef84391200a"
    end
  end

  def install
    bin.install "geared"
    pkgshare.install Dir["*.cdx.json", "*.NOTICES.txt"]
  end

  def caveats
    <<~EOS
      Connect the client to your Geared server:
        geared install --server <your Geared URL> --token-stdin
      Then restart Claude Code.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geared version")
  end
end
