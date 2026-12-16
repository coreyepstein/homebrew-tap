class Hq < Formula
  desc "Team AI operating system — shared context layer for Claude Code, Cursor & Codex"
  homepage "https://github.com/indigoai-us/hq-core"
  url "https://registry.npmjs.org/@indigoai-us/hq-cli/-/hq-cli-5.345.379.tgz"
  sha256 "489721389d96c57154bf13eeb3726bfe3075579284f2f8edbd27403ed6debf04"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      hq-cli ships frequent updates on npm. To stay on the latest release, you can also install directly with:
        npm install -g @indigoai-us/hq-cli@latest
    EOS
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/hq --version 2>&1"))
  end
end
