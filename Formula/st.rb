class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.32"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.32/st-darwin-arm64"
      sha256 "56cd2cfc3944e435c26dff1d1f812cf5422fd0859d5284ddbc207b86760e98e7"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.32/st-linux-x64"
      sha256 "1c51871f09283bab9aea82d8d071690659ca5dad1bf467445446f63554713bf4"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.32/st-linux-arm64"
      sha256 "50aa600b2ad6d449375959c84a4b55d2afe8ecc9be00fad683db293f5f85c72a"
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
