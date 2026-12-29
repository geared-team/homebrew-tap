class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.6.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "a7bf54ee22e64179c3e6764213a1d32ccd47ab7b1ee305d417135aecd6693397"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "bc3289edfc2319479fbf1d7c08ac00555448755051556c569b81b97a0e760cb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "947df15b0c53f176f3c8fff916b5df4437cbf3ddf37749319f91081572b57dcd"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6191826c755da5271564c829aaa6a32cd17d3d1f20ccc2574c89cf60868e08df"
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
