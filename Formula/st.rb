class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.22/st-darwin-arm64"
      sha256 "c206536f9ad22322b45672e91214b617f9f93efec8f91c26c1ad0ed79b4c8a90"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.22/st-linux-x64"
      sha256 "cc21ca9bd8a1f24c38aceecb9ae60f8584589691207435ed453c9ae3ccd32ac0"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.22/st-linux-arm64"
      sha256 "e10d307f4c64b73c3bd33ce74d3485e0b975ea79b8e7f0641792537524a4f0a2"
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
