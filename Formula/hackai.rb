class Hackai < Formula
  desc "Privacy-friendly tracker for building with AI coding agents"
  homepage "https://github.com/crabby605/hackai"
  version "0.4.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/crabby605/hackai/releases/download/v0.4.3/hackai-macos-aarch64"
      sha256 "13e1b56efc9cb16d26cc5bc7d5780637f0cdab1c2750469b06bbd9ad7fb1cd04"
    end
    on_intel do
      url "https://github.com/crabby605/hackai/releases/download/v0.4.3/hackai-macos-x86_64"
      sha256 "61e758a9c44c2873bb96220cf6c4abdcf4706ba95a30c8d26fb0988fc2c098fb"
    end
  end

  def install
    binary = Hardware::CPU.arm? ? "hackai-macos-aarch64" : "hackai-macos-x86_64"
    bin.install binary => "hackai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hackai --version")
  end
end
