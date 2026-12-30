class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "e7b5ea1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/ve7b5ea1/quizalto-darwin-arm64"
      sha256 "e41da95dbdd65ff9df676eaa7bd522d0b7b57f76b328347d0a15466c07c2bc06"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/ve7b5ea1/quizalto-darwin-amd64"
      sha256 "58684db3bbed1ef8bc9bfca2fdef2c999c4553289319e824311cc0c955c2c3ea"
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
