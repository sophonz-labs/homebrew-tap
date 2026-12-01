class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.26/st-darwin-arm64"
      sha256 "35a5ed2595650c79dde3a6ec487b0971699af635d54b5f26e3ceaf4974f1674e"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.26/st-linux-x64"
      sha256 "5d79abb512bedb7d8e8cc87e9b9b855df79dde6ef2e5531f4dce92fef0e5beeb"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.26/st-linux-arm64"
      sha256 "eb27c8f54c3b50376bd33cc5afcaa5c11c584e1358fb68972b4757d061d6a933"
    end
  end

  def install
    # The download is the binary itself, under whatever name the release gave
    # it; Homebrew hands it over as the only file in the staging directory.
    bin.install Dir["*"].first => "st"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/st --version")
  end
end
