class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.3/arbor-macos-arm64.tar.gz"
      sha256 "a1ddcc9f089ba7c13598cca91ecb4102c63d5a4b6227b89e819f2ae5b49e1d09"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.3/arbor-macos-amd64.tar.gz"
      sha256 "8540134b85f2881b7881a8dfd7f5cda3cbaeb38a03f4d9d390bd136f00787829"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.3/arbor-linux-arm64.tar.gz"
      sha256 "ee0666609d202a4bd7b67b94c8eaaf0a7274aee148554008e9206fc480b522a7"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.3/arbor-linux-amd64.tar.gz"
      sha256 "5876b149da3cb8c7c758b0a2a3254e40ac85f7c8f0343fa1e32e7120d3f5aa52"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
