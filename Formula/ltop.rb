class Ltop < Formula
  desc "btop-styled TUI monitor for local network traffic, LAN neighbours and disk I/O"
  homepage "https://github.com/uMaj35ty/ltop"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.0/ltop-0.3.0-aarch64-darwin.tar.gz"
      sha256 "c6836b4f3e2b84fbfd76a6cf299b469332192f9e568592eecb6ea5235f5d0938"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.0/ltop-0.3.0-x86_64-darwin.tar.gz"
      sha256 "c8b3f4e408b24eb893ce0c53e5c26411e9c1dd826c2b7311ee49d6250b0c1a2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.0/ltop-0.3.0-aarch64-linux.tar.gz"
      sha256 "a547d736cb58dd127c7bb0667bd4b4de033a2da01981d4085f0322461cfcc070"
    end
    on_intel do
      url "https://github.com/uMaj35ty/ltop/releases/download/v0.3.0/ltop-0.3.0-x86_64-linux.tar.gz"
      sha256 "b449dc716f2068d8a6fd1e44a8d9a989b9e5543cf6488690ec2e734411dc3201"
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
