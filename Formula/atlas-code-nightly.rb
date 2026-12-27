class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612271033"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612271033/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "6721dcf0fa0201d1ce9f045c9b5d8693c36c71e566cc02dddbd15e3f569b68f7"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612271033/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "0d6f253b384e78a419f290284269570079a25707fd424931ba294fb66eb6e108"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612271033/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a6fa8f52c15724a2014122087bef30828bbaab0443a761083701fa6b6aaa54e"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612271033/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c5e4dc3fefb188d6d24eb1d463af256291488d0224f556b5779e9a73cc08c78"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
