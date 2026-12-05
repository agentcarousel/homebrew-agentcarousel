# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.3/agentcarousel-v0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "b4fe080f2c103a7c8e45479523f95ad3fb95c893a865dfd397a6dd91b405e757"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.3/agentcarousel-v0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "1b510098c47df29733936429a5857ddb4b6bdae2804579ad7d39c3f2d01718c7"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.3/agentcarousel-v0.14.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "65a657bb5bb8cc5392b35ce76cf96b00ce25361b4ecf0966f1652e5944c95de8"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.3/agentcarousel-v0.14.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "84576692218e74bc497999c8a4620869242995a1b0c4693e769acc56eede8afb"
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
