class Wallrus < Formula
  desc "Interactive Three.js desktop wallpapers with cursor parallax"
  homepage "https://wallrus.pages.dev/"
  url "https://github.com/joexk1/wallrus/releases/download/v0.2.0/wallrus-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "097ac0df2cf27b743a3341c88b9cdedd848019c807ddb116fd58c97b54250ade"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  def install
    # Wallrus looks three levels above its resolved binary for bundled scenes.
    (libexec/"runtime/bin").install "wallrus"
    libexec.install "library"
    bin.write_exec_script opt_libexec/"runtime/bin/wallrus"
    prefix.install "LICENSE"
  end

  test do
    assert_match "wallrus #{version}", shell_output("#{bin}/wallrus --version")
    assert_match "alpine_peaks.js", shell_output("#{bin}/wallrus list")
  end
end
