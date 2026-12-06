class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "67dfac1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v67dfac1/quizalto-darwin-arm64"
      sha256 "0118c05c6cd41149d212b3cf57db742ae1fee19a76f5634f9b92addf9a6af283"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v67dfac1/quizalto-darwin-amd64"
      sha256 "61b52f431d291b6b0b838d9d6b38321dd393c5d3d984ce51912f9472ea11c43f"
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
