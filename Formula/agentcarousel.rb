# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.12.0/agentcarousel-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e1470a16bf45916a2c351a8ef3e23ed173d0d61d802482d70b4e5fdc5ae2785"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.12.0/agentcarousel-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "64a31ae4bfb832d9d10b31b5e0dc47b7b869fa0635555720ce4f4737d45bd107"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.12.0/agentcarousel-v0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a85a81603d422404ddad3048d7697d194066646ef8147f28323ca391c26ce677"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.12.0/agentcarousel-v0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dcddb99264d977de35f1f931a1e2087fe557f6cad21885f6ac7ada88f8387a98"
    end
  end

  def install
    bin.install "agentcarousel"
    bin.install_symlink "agentcarousel" => "agc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentcarousel --version")
  end
end
