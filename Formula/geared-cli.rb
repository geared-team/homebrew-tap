class GearedCli < Formula
  desc "Sends Claude Code and Codex hook events to a Geared server"
  homepage "https://geared.team"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-apple-darwin.tar.gz"
      sha256 "1202fc4261c00e89acc8af36caf68bef1ff4c4a2e392ec25f232c81936c67532"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-apple-darwin.tar.gz"
      sha256 "87b4f837a17bcc262fd1125436657db2d7a655c19eee6edf8f6ca05d6493d008"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ed7930cbcc83ae47e7d4f8c96ba01d77fefc41357913882936a14acbd2e00bd"
    end
    on_intel do
      url "https://github.com/geared-team/geared-cli/releases/download/v#{version}/geared-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2fb4be8e0642cbdf4907cd5d48b07ff4914050db74640f150f0d58b2cef9b7e"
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
