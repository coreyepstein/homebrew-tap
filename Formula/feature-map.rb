class FeatureMap < Formula
  desc "Living Markdown feature map, inline agent hooks, MCP server, and graph viewer"
  homepage "https://github.com/coreyepstein/feature-map"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.0/feature-map-darwin-arm64.tar.gz"
      sha256 "e37c35d1d4016ccd1c712ea978af7e781d9c96982b141ef8e6d627543ef2aad6"
    end
    on_intel do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.0/feature-map-darwin-x64.tar.gz"
      sha256 "d54035d23ef3ca6c1b60e8c6e30e91c7a96fe73c7fe7429ed49498d00e271cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.0/feature-map-linux-arm64.tar.gz"
      sha256 "48186254159ca039ccbaea4f1b72c32a22fa2dfcdcb10f94cdd292d98b08cb01"
    end
    on_intel do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.0/feature-map-linux-x64.tar.gz"
      sha256 "2b464078025b5befbecb7ebed3ce7ed3f7de77248c3b1734ed394f538a2caa59"
    end
  end

  def install
    bin.install "feature-map"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/feature-map --version")
  end
end
