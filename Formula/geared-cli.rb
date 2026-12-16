class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "8128ee5d9a17358151e3e4031ef4d22d308ab6299c3a4a9081cd9242e31bd9ad"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "0350520e1137772c938ae65d32bd9bb5a8663f0f00c9e6e5d32992ae6e07daf0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f8a8dcdcc8823fbc584484d332a412568baa2b12ba1427a14b32912f48a1eb13"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ffde8428be694dc70c1060b3cfc061697cee036891c6c5d4aa74eed3642d6989"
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
