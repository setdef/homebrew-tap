class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.7/fledge-aarch64-linux.tar.gz"
  sha256 "f0a5383740001556bd66b345493fc3914338f3ed70efb268af22575aa0c88897"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.7/fledge-arm64-darwin.tar.gz"
      sha256 "961cc3158fe18a7d262f27cbbd547a8c32b08fe3b721e604e85402f40b04d895"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.7/fledge-x86_64-linux.tar.gz"
      sha256 "ea6f6ed267c7f77beaea9c78b643250b99926b7b4aa4b52240d9190afd6f94f9"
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
