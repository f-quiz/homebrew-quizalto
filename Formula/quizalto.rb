class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "09b04a6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v09b04a6/quizalto-darwin-arm64"
      sha256 "2676e4b4f120b43b081d7f7b0c9a60bee69acf1177b28911363ca092bcece8dc"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v09b04a6/quizalto-darwin-amd64"
      sha256 "e795ab3e25a836d7c8bedd5d6a49064ee56fa6f88425c6fb97635ae5413798aa"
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
