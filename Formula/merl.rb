class Merl < Formula
  desc "Keyboard-only code navigator for the terminal"
  homepage "https://github.com/Maksim-Burtsev/merl"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.11.0/merl-aarch64-apple-darwin.tar.gz"
      sha256 "fe9105b8cb3863a9da21c7296142895785381cd92d6a8003e9d9634e1202e56e"
    end
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.11.0/merl-x86_64-apple-darwin.tar.gz"
      sha256 "97d60b6318fc82797ca882ee12daaa03ab80b65450e47429c066adc078fb39ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.11.0/merl-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04b79bb7563256bd36ff31790459d7c0c3dd21374327d50971ebfb6144413781"
    end
    on_arm do
      url "https://github.com/Maksim-Burtsev/merl/releases/download/v0.11.0/merl-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "456390af3f391406c76739edd3726998e85e6f2f2ef5231283ac1a8d83f07465"
    end
  end

  def install
    bin.install "merl"
  end

  test do
    assert_match "merl 0.11.0", shell_output("#{bin}/merl --version")
  end
end
