class Merl < Formula
  desc "Keyboard-only code navigator for the terminal"
  homepage "https://github.com/Maksim-Burtsev/merl"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.0/merl-aarch64-apple-darwin.tar.gz"
      sha256 "0512fe1fd3a81a7eddbc546d6ec244acfd002fe79d5015ebcd6ac9d024ec0a41"
    end
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.0/merl-x86_64-apple-darwin.tar.gz"
      sha256 "8db33656239b4a49060ab7b705bfde5b28ec5f5c934935cf7f2ac81ec904ca7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.0/merl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f75878d25481a6ef5917889f23eda84a7a7296782c95a68f411638493651af7"
    end
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.12.0/merl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a5ed7a98f914445598bf2a13e95b1d5f67656bc3ca79818059eccd9f5272d1c"
    end
  end

  def install
    bin.install "merl"
  end

  test do
    assert_match "merl 0.12.0", shell_output("#{bin}/merl --version")
  end
end
