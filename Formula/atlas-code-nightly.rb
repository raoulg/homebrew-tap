class AtlasCodeNightly < Formula
  desc "Atlas — your code's topology: the nightly build"
  homepage "https://atlas.pttrn.io/"
  version "0.75.0-nightly.202612101837"
  license "AGPL-3.0-only"

  # A nightly of `next`, built when `next` has moved and its tests are green: one pre-release per build.
  # It installs `atlas-code-nightly`, beside the release's `atlas-code`.

  on_macos do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612101837/atlas-code-aarch64-apple-darwin.tar.gz"
      sha256 "790c97c4813c11b170a14d83999d77a840be9a3a7eaf3d1a5c4ae45d83b466a0"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612101837/atlas-code-x86_64-apple-darwin.tar.gz"
      sha256 "aee682642136c9076de2485a671e5fbe5312c8363bac1b56480f6fcd045056dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612101837/atlas-code-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "597cc842b5bc6f5a2ad8c2559d8232f8cc6f548d29bf41bd63f676455c27ef4a"
    end
    on_intel do
      url "https://github.com/raoulg/atlas/releases/download/nightly-202612101837/atlas-code-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65e9308d697342343f4d0a93fe6b63829abecd1010bf43a82cef24388c7604e8"
    end
  end

  def install
    bin.install "atlas-code" => "atlas-code-nightly"
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/atlas-code-nightly --version")
  end
end
