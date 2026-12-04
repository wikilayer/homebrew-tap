class Wikilayer < Formula
  desc "Personal wiki server"
  homepage "https://wikilayer.org"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  on_macos do
    on_arm do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.3.0/wikilayer_1.3.0_darwin_arm64.tar.gz"
      sha256 "1e82c866afab7aafd0057939c0fdb037403946d5c5d4b67c09f282d0df4f36a1"
    end

    on_intel do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.3.0/wikilayer_1.3.0_darwin_amd64.tar.gz"
      sha256 "e16209091eb89c8d450cd5c7592c28e2d7d892ad74cc008c9a8ad95c3d19a372"
    end
  end

  def install
    bin.install "wikilayer"
    pkgshare.install "LICENSE"
  end

  service do
    run [opt_bin/"wikilayer", "standalone",
         "-data-dir", var/"wikilayer",
         "-postgres-bin", formula_opt_bin("postgresql@16")]
    keep_alive true
    log_path var/"log/wikilayer.log"
    error_log_path var/"log/wikilayer.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wikilayer version")
  end
end
