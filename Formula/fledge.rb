class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.35.0/fledge-aarch64-linux.tar.gz"
  sha256 "ad61ce003362cc15982ceace92d0881d89016cb58069bfc1bf2b231049481b95"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.35.0/fledge-arm64-darwin.tar.gz"
      sha256 "221d95a67cb69fea5273c26f9e88f4d69bfb71c5d9a22f4f3d402c42d6399661"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.35.0/fledge-x86_64-linux.tar.gz"
      sha256 "28cfae64898a0cf7ab965d72373bca74b662e22987150fb751a63d1975bcd482"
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
