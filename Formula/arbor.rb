class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.7/arbor-macos-arm64.tar.gz"
      sha256 "e0b0aa4e96a1c1c7a3504b356dcba59d44be3d6e353c13a3489d98ee471a483a"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.7/arbor-macos-amd64.tar.gz"
      sha256 "bca2a58f8434bafe473390cb840ad91866b1c91b0a6cf21a9e0b1e19dd2318a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.7/arbor-linux-arm64.tar.gz"
      sha256 "17e68870e6205a961ca5e4441b5b7ab1190493f4dc52c9b4871aaddc88cbeb2b"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.7/arbor-linux-amd64.tar.gz"
      sha256 "23043d31d19384cb11ae10ff662313ce47f0e101676bf736df65246b58709d79"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
