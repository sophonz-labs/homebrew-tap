class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.30/st-darwin-arm64"
      sha256 "efb5c78ee1424252c81f7eb351b018ab280ad05f6e130e273dbf23cac6e12b97"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.30/st-linux-x64"
      sha256 "a4980eee389991e3f8f55b09bd940facb68ab6982280af81b6cfac5d441fe54e"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.30/st-linux-arm64"
      sha256 "8d17944f31e5ed3289496ff72622dea9bb28093667f1060800c3e0bcc2bfb369"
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
