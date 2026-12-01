class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.28/st-darwin-arm64"
      sha256 "f35bdb2f1255a10a3177f9c8cbcf8eaf9e2c6cf11f19a825c0959ab90ed4c7a1"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.28/st-linux-x64"
      sha256 "a2d83be83bb76ebd0069479a2db2535e17af5498a865cf6374ae618abb824315"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.28/st-linux-arm64"
      sha256 "7f497ec2b84a037904e61a4deb2500979de8a558f053fde28a9bc510ef4ea246"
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
