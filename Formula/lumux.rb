class Lumux < Formula
  desc "Like tmux, with native Windows support — lightweight, tmux-config-compatible multiplexer"
  homepage "https://github.com/hgaol/lumux"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.0/lumux-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "61c0188b0a6b8a0a92e7ab4da04339965f54cedb93b28647d189a1008536bd56"
    end
    on_intel do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.0/lumux-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fca6cb97d7fcdef79add9abe059746fc667d6b7909bcc07edb49380cbf3506a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hgaol/lumux/releases/download/v0.1.0/lumux-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07c1a7812a55ca774e9197a400ca8f8df71359f133d8db8af4a2d3e8fea33cd9"
    end
  end

  def install
    bin.install "lumux"
  end

  test do
    assert_match "lumux #{version}", shell_output("#{bin}/lumux --version")
  end
end
