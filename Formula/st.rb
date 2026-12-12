class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.34/st-darwin-arm64"
      sha256 "8fc4e3397923f317f75cc562e35dc5d8d4179851054ba821fd01b54fa0a7e08b"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.34/st-linux-x64"
      sha256 "b3aee9fc46c8d3abfdcc082889d9110c674906de3c63f88d0ace607739898f8c"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.34/st-linux-arm64"
      sha256 "cf5d53d3540e2bcd364e31bd07362cce6bd18b2044bf15e0d0af61465b81b545"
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
