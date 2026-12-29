class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "84c819b"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v84c819b/quizalto-darwin-arm64"
      sha256 "82255d94791d46be815963d4fbea33a240ab60d5e55e639b07bbdde3ad5ee957"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v84c819b/quizalto-darwin-amd64"
      sha256 "b2c5d2ff07ca462daeada1e10ccc8ea6ea788d66ce91503ac39b233da24197d8"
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
