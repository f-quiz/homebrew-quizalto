class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "029f34f"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v029f34f/quizalto-darwin-arm64"
      sha256 "364ef535c6fac43722fce59c1b7581c202e6f7a0d9d0db631143a757fb171c95"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v029f34f/quizalto-darwin-amd64"
      sha256 "418b7eea93963ee44c1b2a3f434ff03bfa4934ecc1e1c30d13767edcf49deaf6"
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
