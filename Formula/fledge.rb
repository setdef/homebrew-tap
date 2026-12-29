class Fledge < Formula
  desc "Packages software written in Ruby so that people can run it without installing"
  homepage "https://github.com/setdef/Fledge"
  url "https://github.com/setdef/Fledge/releases/download/v0.36.0/fledge-aarch64-linux.tar.gz"
  sha256 "66b42d9de7df7dd57612d6c8347dcc6fd1557b93ae34d87249c762419c376788"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/setdef/Fledge/releases/download/v0.36.0/fledge-arm64-darwin.tar.gz"
      sha256 "c585032fe231fe4e0c34b1d27b8b42b6057c38de4d7a1551c688f1c85105ed87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/setdef/Fledge/releases/download/v0.36.0/fledge-x86_64-linux.tar.gz"
      sha256 "ed5490943c1e0e5ea269ade73ca5c8d2c0cc26a846399e75573e83a05597dc9d"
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
