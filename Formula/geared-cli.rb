class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "864cca14ab6883067b2000e985f8601e9a3003656f09ba66cd536b46f9cc0eb5"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "2277776b209f6a6c9d1f307c3e67d04331163ef7cbf9c2b65478febf1c67b36c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79e177fe40eb9825dfbf7cc8ea4afd60c7a74101b71a02d7b223b1b140f8a56f"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "96b9ea403bf6ee9fb6c7d1520696fb062f0feb288c024b90dc67836d02adeb4b"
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
