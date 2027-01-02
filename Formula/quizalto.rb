class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "de9a538"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vde9a538/quizalto-darwin-arm64"
      sha256 "245064fe541a1b8a60ecfcb440e6844d84fe5f536db940187b1d9d403f3fd226"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vde9a538/quizalto-darwin-amd64"
      sha256 "c9fe143bd0a821085d1b108da2e2d8990eae2fc7393b3b022ab415f4e15485f1"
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
