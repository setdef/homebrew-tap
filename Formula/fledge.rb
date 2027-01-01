class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.37.8/fledge-aarch64-linux.tar.gz"
  sha256 "29baa1b65b3f7fb8dd7f32802b0594cc02bf1ad04e50647cec3d6a0d1ba8db93"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.8/fledge-arm64-darwin.tar.gz"
      sha256 "c4a3736da59e0aeba7d08c0fd444f9dd4de31c60b39898233e386ee39b1c2110"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.37.8/fledge-x86_64-linux.tar.gz"
      sha256 "1125338f6c54e9f2dc253a92b552e2a23eff7438603c139f11215f0a7e1cc3d1"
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
