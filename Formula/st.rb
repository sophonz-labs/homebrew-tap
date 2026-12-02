class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.31/st-darwin-arm64"
      sha256 "d4e85016f57b6377fcb287df683d157d2222e06c25c431ea54078e03466b24f7"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.31/st-linux-x64"
      sha256 "34ae6f4f22900888eb9e72e877d562172684e1e71a5264853e2eb97764be1cb5"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.31/st-linux-arm64"
      sha256 "319011de1b632f788c3a553f5b2a0ec8f3b771d334d26b95c53ad63a51246daa"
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
