class Merl < Formula
  desc "Keyboard-only code navigator for the terminal"
  homepage "https://github.com/Maksim-Burtsev/merl"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.1/merl-aarch64-apple-darwin.tar.gz"
      sha256 "c48f0ee41562bd18e5632914960adbb0f5bf91db8f65fa34c59e30efad94588a"
    end
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.1/merl-x86_64-apple-darwin.tar.gz"
      sha256 "de5c89cdfb173b93886f1797467d55c1f07b2bf9b8b502fa2c3d793316fc55e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.1/merl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a90062c80f9b2d83c39c96a55a97d584452d958e710a873f1132d0dc32ed53c"
    end
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.1/merl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "111c0a01df5477b41a1f1fd66219e50c85671f09b6474cb2cdef5778b07c51a3"
    end
  end

  def install
    bin.install "merl"
  end

  test do
    assert_match "merl 0.12.1", shell_output("#{bin}/merl --version")
  end
end
