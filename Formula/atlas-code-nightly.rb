class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612091048"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091048/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "3a6cca8be98033102fa1f6b51d2eb3dab155bd36a653b09ecb9ba19568760418"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091048/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "cfe32957b8443bc3380de83138d643db41ba9b03e78561a76556e952360d3c98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091048/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74392f57989c038222cfd936baa58994a5fc217a5012977d0847ad5085c49c0e"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612091048/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8be475b7d88a3e36cc564cdada0ba2ef3b2cd91c8fe4428f14dfad9e8d05a825"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
