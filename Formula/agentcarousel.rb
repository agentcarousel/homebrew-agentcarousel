# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.0/agentcarousel-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "2e8cd734c2543e5d9856e26335e15ef508a655e32276d2c768369b7d80734336"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.0/agentcarousel-v0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "7dfa6f7cbf435f1ec9c1ef7b7cbea89122123a393ef046e75dadc5e217521ba3"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.0/agentcarousel-v0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49a331bb48741bb1a11e04bc08c5b72b188a68af49dde997798bea76642cf922"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.0/agentcarousel-v0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f85e327b64029596bc85deb6fa4de0e5a85c5dfb2e3fe8f43fdcda5b892e0163"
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
