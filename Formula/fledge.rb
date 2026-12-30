class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.2/fledge-aarch64-linux.tar.gz"
  sha256 "3cc65b63a5f49f37424eb3483f834098f5c8bd62275f68fff572cb6b0a3f5029"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.2/fledge-arm64-darwin.tar.gz"
      sha256 "7010085b87818dc34e7ad6bf3d8d3b863bfec163b77c3e68c4cdc30b70301baa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.2/fledge-x86_64-linux.tar.gz"
      sha256 "5e8c0d8842b9d7070d95c92afe6cea7732c59a4ecfce77fac3168b439982f713"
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
