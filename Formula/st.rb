class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.33/st-darwin-arm64"
      sha256 "599ee04f55db32d8993996b8ff61048c46cc03b23c0af48b10c6c0eaecef6f73"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.33/st-linux-x64"
      sha256 "aed04e59efd9e25a57628023d688fac62181ec27964bd2f10f03acb6c5b348fd"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.33/st-linux-arm64"
      sha256 "9168e6a2d2532c855da388fb9f09562db1f60834bfc510d2af3922032cfd4e9d"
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
