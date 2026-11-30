class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.23/st-darwin-arm64"
      sha256 "8bfbc85591e9c3ab3ee5dcc63ebe666c37978cba90be328757d161d5ba9915c1"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.23/st-linux-x64"
      sha256 "856127d51e4cc165b55ee16da0d96c09b81bdaff5c623510af370a4030eeb5ef"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.23/st-linux-arm64"
      sha256 "d79c2df59343e0ea196a58b6a03d0c3280ddf0a97ed0567b3f916fe3da195274"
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
