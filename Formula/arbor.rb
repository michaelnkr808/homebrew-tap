class Arbor < Formula
  desc "Desk for the coding agents you run in tmux"
  homepage "https://arborcli.dev"
  license "MIT"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.2/arbor-macos-arm64.tar.gz"
      sha256 "3d8d2f4410a34a818be58e39cd686d1b7aaea4f15a3afbfe095a79d10ea94424"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.2/arbor-macos-amd64.tar.gz"
      sha256 "9dc5c35366fa1e1d88ba790e90503b30372dc71a0c9f618a27d109f5b0abb37e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.2/arbor-linux-arm64.tar.gz"
      sha256 "58080d338993971e788915c9efaeef304d85d94f779e83396a197d4dd8336f5e"
    end
    on_intel do
      url "https://github.com/michaelnkr808/arbor/releases/download/v0.1.2/arbor-linux-amd64.tar.gz"
      sha256 "de98dc0d8c69985693e525a4f4acc860cc9e3927411792f0d100e074b7c945a4"
    end
  end

  def install
    bin.install "arbor"
  end

  test do
    assert_match "arbor #{version}", shell_output("#{bin}/arbor --version")
  end
end
