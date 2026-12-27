class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "26a7c81e4f54a94a4b29a943226fbadbafbeb5e98672ce9d47a639ae2f3646ae"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "e56ef475bab5ef5be9126ae90453618217699ce583506592a4d8e412e15f0fc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "438767e5846a68643990f45141778844e92c3d1cb229124cb2a9e8ca82deb79f"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af95e7fb86a960708c122f216cee25d0c7a7ab20bafe3aaabd183f29f4b60d73"
    end
  end

  def install
    bin.install "geared"
  end

  def caveats
    <<~EOS
      Connect the client to your Geared server:
        geared install --server <your Geared URL> --token <token>
      Then restart Claude Code.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geared version")
  end
end
