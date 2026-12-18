# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.16.0/agentcarousel-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "1bb481ad3333f6cb20f78e11662aace20c8a1bd64c99e3e8e2a0a084e55c8d21"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.16.0/agentcarousel-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "bfa2d8ed35d503fa783d856072ee879a45191e8c75baf94c81e627e8736956ca"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.16.0/agentcarousel-v0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dd964ad0f1eef6d76d857dcbcdc2f843ee69050474d9fdbbb0fff7483add65b4"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.16.0/agentcarousel-v0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d775bf09809cb722c21a3d90de03844ad646990f7b8bddeb2484ea13754c563"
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
