class Ltop < Formula
  desc "btop-styled TUI monitor for local network traffic, LAN neighbours and disk I/O"
  homepage "https://github.com/uMaj35ty/ltop"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.2/ltop-0.3.2-aarch64-darwin.tar.gz"
      sha256 "2eff4e5aea97b8ff8e1e330b9a9acecd3518e5b1fcc119edbb407b6d6054ffd8"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.2/ltop-0.3.2-x86_64-darwin.tar.gz"
      sha256 "cf50f0b92b552e82378b05e38acee33233165c665b101d16688fb7fc2d143858"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.2/ltop-0.3.2-aarch64-linux.tar.gz"
      sha256 "c3bc1f4438bf79306b8701f1d9f08d23036c7773ec17446cd9b727aa93e3c95b"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.2/ltop-0.3.2-x86_64-linux.tar.gz"
      sha256 "79c549c2e123a5dd3d7d2387eefbe3fa65305b774aef54ff4d242f1d65d390d9"
    end
  end

  def install
    bin.install "ltop"
    on_linux do
      bin.install "ltop-bpf"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ltop --version")
  end
end
