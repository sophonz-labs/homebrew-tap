class St < Formula
  desc "Share the terminal session you are already running"
  homepage "https://sophonz.io"
  version "0.5.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.sophonz.io/v0.5.29/st-darwin-arm64"
      sha256 "7ec3db32415b3c99a4bc6c575df1d42977c4c800cef392740eec242d40f34ef3"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.sophonz.io/v0.5.29/st-linux-x64"
      sha256 "ec86a7fb7fe54e428aa36e381a46a8117d29c283499785b4e308bb28bbfedc6f"
    end
    on_arm do
      url "https://dl.sophonz.io/v0.5.29/st-linux-arm64"
      sha256 "d156bff971b6638fbea20789f74baeb4be2c624e4dcba65ae384841fa1cd8ba5"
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
