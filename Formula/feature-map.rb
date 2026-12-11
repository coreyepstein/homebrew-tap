class FeatureMap < Formula
  desc "Living Markdown feature map, inline agent hooks, MCP server, and graph viewer"
  homepage "https://github.com/coreyepstein/feature-map"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.1/feature-map-darwin-arm64.tar.gz"
      sha256 "7e3126b51378af31fcd70f82e9302aaa5a7591d65704fa49529b43407273f951"
    end
    on_intel do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.1/feature-map-darwin-x64.tar.gz"
      sha256 "0791059e3c355eec8c08c1d70990f3e39fcfe0875ee68efc25ee7523e8d520f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.1/feature-map-linux-arm64.tar.gz"
      sha256 "6da1c86364be71124737ab1c6fefdf6ae7f221e7f42f6996fe3f109dd819dfc3"
    end
    on_intel do
      url "https://github.com/coreyepstein/feature-map/releases/download/v0.1.1/feature-map-linux-x64.tar.gz"
      sha256 "f2f725bd9aa5b6b39ce12cb0d8414c66750c8848f837cde6eafd63a6251f3501"
    end
  end

  def install
    bin.install "feature-map"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/feature-map --version")
  end
end
