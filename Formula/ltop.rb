class Ltop < Formula
  desc "btop-styled TUI monitor for local network traffic, LAN neighbours and disk I/O"
  homepage "https://github.com/uMaj35ty/ltop"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.1/ltop-0.3.1-aarch64-darwin.tar.gz"
      sha256 "63ad2bb798b2f4191da566d5f0d075035db181d538dff52f45bf36437cd7ba46"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.1/ltop-0.3.1-x86_64-darwin.tar.gz"
      sha256 "74fd0d979a91a48fa50d5db2345882d6ceab712fd3440da93f5637752f4287e6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.1/ltop-0.3.1-aarch64-linux.tar.gz"
      sha256 "256740e19678c2507db5dff8ce58efe0663fa89821033f43c57beb1e6b2d2fd3"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.1/ltop-0.3.1-x86_64-linux.tar.gz"
      sha256 "3c24c82eb00fa7f3c37cb54c6bda1a887be761484ee7aa1a0b2b4de5ecc1d64a"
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
