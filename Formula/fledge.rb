class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.4/fledge-aarch64-linux.tar.gz"
  sha256 "c19b0819832ebddef90d60ac97abcf4228c9257952b962b4a41bc69343a89f7d"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.4/fledge-arm64-darwin.tar.gz"
      sha256 "699eec61fb4a154678038cade7832c0f58252c9bc1fb5c8beb13b1b4e2c59a22"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.4/fledge-x86_64-linux.tar.gz"
      sha256 "efa2028b65c6a37f075f8288352b1c16ae90287184b6d081ad4da9ab60167f1c"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"fledge"
  end

  test do
    assert_path_exists bin/"fledge"
  end
end
