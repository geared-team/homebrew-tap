class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "90799c5483ae63018f52ca6f5f24ae95aa724a0f53d5b565249d1380aa632e6e"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "c4090ed1eb0248c4a1d193db8e62d2172e3cb63c9f1ed7664899fb67d2693963"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c79824052813ba053724ec6663d313dc23799c2d049d3fc9c714bc809d4c230"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef61e23de7fbf688620b3761410d93809334104572594768d9dd63a820e2bfd1"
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
