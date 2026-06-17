class Lumux < Formula
  desc "Like tmux, with native Windows support — lightweight, tmux-config-compatible multiplexer"
  homepage "https://github.com/hgaol/lumux"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.1/lumux-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "e2773afe0c0b0868479369dc0669409d44746fe61a0cae07e7de7e7a12cd791c"
    end
    on_intel do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.1/lumux-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "9d6427255f0524bd12040fb47b18dec21d0f2bf85c77865c977b022393f169d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.1/lumux-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3449ceaf5e73753e29a74f0abf1819054e4045a3a144151e7d41df55d50fd7e7"
    end
  end

  def install
    bin.install "lumux"
  end

  test do
    assert_match "lumux #{version}", shell_output("#{bin}/lumux --version")
  end
end
