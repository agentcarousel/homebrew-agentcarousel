# Template. packaging/update-homebrew.sh renders it into the tap's Formula/agentcarousel.rb
# for each release; the upper-case placeholders are filled from the release's SHA256SUMS.
# Prebuilt binaries only: no Rust toolchain is needed to install.
class Agentcarousel < Formula
  desc "Unit tests for AI agents: behavioral tests in CI, LLM-judge scoring, signed evidence"
  homepage "https://github.com/agentcarousel/agentcarousel"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.0/agentcarousel-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "128d6309f248c999b011d7db25a4f4603063410d54280c585cda69f5c05bc473"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.0/agentcarousel-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b1c65f96aba5611141bbf7bfb476491bd19788595f2086d47b8147211fa019b"
    end
  end

  # Linux uses the static musl builds: they run on any distribution, whatever its glibc.
  on_linux do
    on_arm do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.0/agentcarousel-v0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5da317ad9787213f601e7948de7d308fbec8306500fec93527a7eb7081afcbe2"
    end
    on_intel do
      url "https://github.com/agentcarousel/agentcarousel/releases/download/v0.14.0/agentcarousel-v0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81ed2288114de2a201dee06211d903d7ab29fdb94fd97ff1eea6858319c13b66"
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
