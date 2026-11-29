# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.1/agentcarousel-v0.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "e42b168df7c9a70e7150b9999c43827fa3ff1ed06a99d3150d7c5bac31db92aa"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.1/agentcarousel-v0.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "b9ec50b8b296e0db32507ebcade2e5b648721fe8f8f30be7526fda0807d677a3"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.1/agentcarousel-v0.13.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3468e9ff64bbc29e4be026e29a1fcb651ee350b7cffc60f1bfb79051dda50b7c"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.13.1/agentcarousel-v0.13.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "702d09b4beac156c14bbe1520ded41c973f8f0b6ca0c4fda359c645d60c7ea17"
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
