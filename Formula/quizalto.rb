class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "e11f3cb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/ve11f3cb/quizalto-darwin-arm64"
      sha256 "326be774828ef294835b00e64fad5011e1f93375c3ea97c94477119a5e9f05b3"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/ve11f3cb/quizalto-darwin-amd64"
      sha256 "4ca7208a9ede9594fa8efbe9621ea6390a86cff877172427709d5a30b9c92837"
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
