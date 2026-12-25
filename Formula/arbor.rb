class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  version "0.1.1"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.1/arbor-macos-arm64.tar.gz"
      sha256 "8db1581253bba1c40864c300e7cb11e4e4f42afc7fd5be47e4f3cd374fd83cb6"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.1/arbor-macos-amd64.tar.gz"
      sha256 "a6b8412fdc12c9d51726e0d4addb77e104f1a69e7f3a6964fe5d6e177d89f086"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.1/arbor-linux-arm64.tar.gz"
      sha256 "ef98a464f08071c2b704e26ffc2d855c908155804962e10ec7306615ab94a2ef"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.1/arbor-linux-amd64.tar.gz"
      sha256 "9a883ee793408e2ddc429b11ea2b739b46c2b2ed424f40ae1276ecfc4fcfcd70"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
