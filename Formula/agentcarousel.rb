# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.2/agentcarousel-v0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "14da063ceedf3fb061d5e70ceabfc30b155829b9496c214799dd8992d0b07a05"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.2/agentcarousel-v0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "7070709313295d8fbeef93cb34cb4b90eac2cd89a3b0ace072bddb7280d76048"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.2/agentcarousel-v0.14.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17da3605e3943f91539e9dd41be24e545fca38666cc9a3e495aa0e1758d04b7b"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.2/agentcarousel-v0.14.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf437761e28ebd00b7663d831fdea37b44aa4150070d8597d1ecfa51776d8a04"
    end
  end

  def install
    bin.install "agc"
    bin.install_symlink "agc" => "agentcarousel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agc --version")
  end
end
