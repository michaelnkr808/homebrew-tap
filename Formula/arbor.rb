class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.6/arbor-macos-arm64.tar.gz"
      sha256 "8b7a902a20524a032240e1c9dec6fd803090e0c9a79b31ecf8642a809625171b"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.6/arbor-macos-amd64.tar.gz"
      sha256 "33bd2fa149bf25813eb7a120caf1715aa3fe16f2017ea76869793d5225e77893"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.6/arbor-linux-arm64.tar.gz"
      sha256 "b654b73b4d4dab657c8f47169c0de818f6622561a332ff37afe68166154d9378"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.6/arbor-linux-amd64.tar.gz"
      sha256 "eb2bf9296b0187268be92c4dfdec01b6c1bdf1e0ba6decdcb43246ca2758c378"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
