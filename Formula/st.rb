class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.27/st-darwin-arm64"
      sha256 "3ebcf94508c00cb31421f9274348666bb42c543108e56f5070eceecda895fbe6"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.27/st-linux-x64"
      sha256 "3877729d75d6735cd85bccc02e917c14a856c0820b242fcd3cd4fe1999494522"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.27/st-linux-arm64"
      sha256 "9c98fc998d9c5ee01488c37f771fb2408c0fe91a2b21f0bf40788d05905847aa"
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
