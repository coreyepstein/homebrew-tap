class Hq < Formula
  desc "Team AI operating system — shared context layer for Claude Code, Cursor & Codex"
  homepage "https://github.com/indigoai-us/hq-core"
  url "https://registry.npmjs.org/@indigoai-us/hq-cli/-/hq-cli-5.47.17.tgz"
  sha256 "2a15e6dde16f53bda7be83c2bf410740c4adcdf89f0b894d3b1a71f8ea156e9a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/hq --version 2>&1"))
  end
end
