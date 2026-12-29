class Templates < Formula
  desc "Creates a project from a template"
  homepage "https://github.com/sonsu-lee/templates"
  # Renovate updates only formulas with one file for every system, so this is the npm package.
  url "https://registry.npmjs.org/@sonsu-lee/templates/-/templates-0.1.1.tgz"
  sha256 "b1f835572a095b51d970bd8fdb6c3ba62905fe1ab2e2055edd6df0a3dc4ce8d8"
  license "MIT"

  depends_on "pnpm"

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "bin/#{os}-#{arch}/templates"
  end

  test do
    system bin/"templates", "create", "demo-app", "--template", "astro-static", "--no-install"
    assert_path_exists testpath/"demo-app/package.json"
  end
end
