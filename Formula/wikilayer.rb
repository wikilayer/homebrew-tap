class Wikilayer < Formula
  desc "Personal wiki server"
  homepage "https://wikilayer.org"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  on_macos do
    on_arm do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.6.0/wikilayer_1.6.0_darwin_arm64.tar.gz"
      sha256 "a6eb0bf10eee43c53ec03f4cd9c3e35d42b1fad5e72acecafa5c4a7fe1f9ff4b"
    end

    on_intel do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.6.0/wikilayer_1.6.0_darwin_amd64.tar.gz"
      sha256 "4eddbffafafbacc9b18dce5ac927bc97326206df06378824afc040a933ac608e"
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
