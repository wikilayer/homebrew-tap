class Wikilayer < Formula
  desc "Personal wiki server"
  homepage "https://wikilayer.org"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  on_macos do
    on_arm do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.3.1/wikilayer_1.3.1_darwin_arm64.tar.gz"
      sha256 "350dc0c4534b4b63a62feb34efa541933db608966e2bd2925b8da4de978fb160"
    end

    on_intel do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.3.1/wikilayer_1.3.1_darwin_amd64.tar.gz"
      sha256 "d707205c7e26f93a31bb13042d386e966cb9d26014eed2caba2270276dfb44fd"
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
