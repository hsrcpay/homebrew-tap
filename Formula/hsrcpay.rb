class Hsrcpay < Formula
  desc "Command-line tool for HSRCPay"
  homepage "https://hsrcpay.com"
  # HSRCPAY API Client License v1.0: not an open source license, it has no SPDX name.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/hsrcpay/cli/releases/download/v0.1.0/hsrcpay-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "df6a164799024f894c35b05f438201295a9732d1b748cf0df1be496a3bc5ff60"
    end
    on_intel do
      url "https://github.com/hsrcpay/cli/releases/download/v0.1.0/hsrcpay-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d7f5c6b26762f78f9fd3905c7dc53f7e3cf0d3d5939e1fda8c8cfa4f3c8ae63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hsrcpay/cli/releases/download/v0.1.0/hsrcpay-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d188aa790789c8ff607770678257b41fc813f2aadbf2fac875416305975cb69a"
    end
    on_intel do
      url "https://github.com/hsrcpay/cli/releases/download/v0.1.0/hsrcpay-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b6bab4df29e8d860bb0bbaf45fba8ebbe83ea15a402489fca6338ffc83ef8ea"
    end
  end

  def install
    bin.install "hsrcpay", "hpy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hsrcpay --version")
    assert_match version.to_s, shell_output("#{bin}/hpy --version")
  end
end
