class Wikilayer < Formula
  desc "Personal wiki server"
  homepage "https://wikilayer.org"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  on_macos do
    on_arm do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.4.0/wikilayer_1.4.0_darwin_arm64.tar.gz"
      sha256 "c0ab530c4597a7709b90ecd56ff4c7a9cd3951c145fe58d2425695ceb8f68f39"
    end

    on_intel do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.4.0/wikilayer_1.4.0_darwin_amd64.tar.gz"
      sha256 "28fbf45fa91f6bf77ce80d19789540b43e6f5733ef3c4d38fe5e7177ab356f5f"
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
