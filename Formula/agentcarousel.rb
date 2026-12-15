# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.1/agentcarousel-v0.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "47aaafcd0f533741d7fd204cd7092b5a45c7591ba98b9fb612da9ca5598c9e64"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.1/agentcarousel-v0.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "ccc1e5c2f15eec83a01cfb23454f020a3aff526a75db06005d6ddb629cb93a13"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.1/agentcarousel-v0.15.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "92c39dc33ad2379210f47e4e21578bbfc959641baa656737f017c745a9f0ac86"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.15.1/agentcarousel-v0.15.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91bd5452a8c26d772e46ef136f75332e24928eb1e36e56155379dc7a3c699938"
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
