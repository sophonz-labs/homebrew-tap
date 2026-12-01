class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.24/st-darwin-arm64"
      sha256 "e963861388b559d6bcaf2a65d170def9329a3fce418a74a00443d82ef872c8e4"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.24/st-linux-x64"
      sha256 "4d6fbb7c1d613b18f46c9485cd4950c0b99a40326295ca1c20b5b9ec81c7dfcc"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.24/st-linux-arm64"
      sha256 "3fdddcdeae78d51e4768fe9acb8ef44d55f3e2ee9a2dff6451c6ae16c2c2ccf9"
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
