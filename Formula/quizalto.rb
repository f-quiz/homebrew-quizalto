class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "9dc4540"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v9dc4540/quizalto-darwin-arm64"
      sha256 "78a04af65f2004f2ff3eeb0c10979204a68fb453acf21ebb2d5d94d6f53631ad"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v9dc4540/quizalto-darwin-amd64"
      sha256 "ff349ac0a8fcf4155bb25d424f2e4ce21a2cac2ef18e57c7f89986703dac9552"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "quizalto-darwin-arm64" => "quizalto"
    else
      bin.install "quizalto-darwin-amd64" => "quizalto"
    end
  end

  test do
    system bin/"quizalto", "--help"
  end
end
