class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.25/st-darwin-arm64"
      sha256 "6de91a8e584040a2f83b8f12b7893ea98262c7101d6bac3dbf57322c6299016f"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.25/st-linux-x64"
      sha256 "474fd1d65e987b8f03a55b0bd9915bd700fc2adc2e1ec3ac3ff0b94026a2c320"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.25/st-linux-arm64"
      sha256 "487d0811aba70cd0bb27624a60a8ef4a0e78b5826b581662a8aa2b026523b424"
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
