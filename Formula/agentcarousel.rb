# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.10.1/agentcarousel-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "7696c7711269be6debf248aec8531dd57222e640b5cf81cac723436ba0bd0e0e"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.10.1/agentcarousel-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "91cb9f0f8253fcebf22d6397635c77b850cce7f6e0caeb365a2eac540cebd373"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.10.1/agentcarousel-v0.10.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9c3b1d4e8e41d664e13ff944b01440a4e5d94ed33b10f7732dc3edaca0532d5"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.10.1/agentcarousel-v0.10.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ccfcf6fc3d4ab56fd63f28d18e71ef1eb489cb1ddd666d67d93ce739e5be3b1a"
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
