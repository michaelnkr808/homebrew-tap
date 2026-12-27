class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.5/arbor-macos-arm64.tar.gz"
      sha256 "7d04881c5243d7c649cf9bb2218401b634dada5a111ce37775fef823d77e6bbb"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.5/arbor-macos-amd64.tar.gz"
      sha256 "f640c337ce1753f24bec173c516ad930ad76573738ab1ff607d1457b17196943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.5/arbor-linux-arm64.tar.gz"
      sha256 "2eeb7c336728f0daa612343bea3a70d8b9fe93d9b2d8c98dde9151f36f362ca3"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.5/arbor-linux-amd64.tar.gz"
      sha256 "9c81a125ed37b0d9b7e60da381a97cb3747d11116ce256f38ed073801efaef91"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
