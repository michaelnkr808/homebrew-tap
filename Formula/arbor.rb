class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.4/arbor-macos-arm64.tar.gz"
      sha256 "762fff58f24646267d55de41172536f4fa1ce7ea39c6c93191e4f069b0e8d4f1"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.4/arbor-macos-amd64.tar.gz"
      sha256 "42f56a711c97e814e4e3e47cf81c0d7089b10957d84bb65bf2c26387f2a3c375"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.4/arbor-linux-arm64.tar.gz"
      sha256 "6a4b968e9f14bd2e126de309b34e0d39beb1b4a16b2ca82f089c493a67fcd5b4"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.4/arbor-linux-amd64.tar.gz"
      sha256 "28666c7e9d759e3efd8b99fb210efda0681aa98ba6485f8e6b497f459ee1dbea"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
