class Wikilayer < Formula
  desc "Personal wiki server"
  homepage "https://wikilayer.org"
  license "MIT"

  depends_on :macos
  depends_on "postgresql@16"

  on_macos do
    on_arm do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.5.0/wikilayer_1.5.0_darwin_arm64.tar.gz"
      sha256 "baedcbe131dec2252a62c75e08d4d5592c91bc3a733edb6a04fc760c62f502d5"
    end

    on_intel do
      url "https://github.com/wikilayer/homebrew-tap/releases/download/v1.5.0/wikilayer_1.5.0_darwin_amd64.tar.gz"
      sha256 "6f324826cb85a294f0016153803587d6bc234f749ace990b6361e08af5ede58d"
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
