class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "b3c225fcb31e5cd91ca1fcee41e3879bc6e6422afec5e194fe139fc397e10c2e"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "75a644f6b46431e41e256900f4951ac33be9cb5896bbde8239483fa28b799395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4c37920ec8bae41b3d7bdd47b4f8ca9656fa0a66227bb9178fb3ca99a4c9cd30"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51054e929c00c8250748b01106c048a78f73aed66f9ce20c7bc7635de6fda1df"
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
