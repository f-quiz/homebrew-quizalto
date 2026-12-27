class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "d84ce0c"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vd84ce0c/quizalto-darwin-arm64"
      sha256 "d77319585851cd9d06399ce6ec091fb74d74e994146a1eded26f3d067439dcb4"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vd84ce0c/quizalto-darwin-amd64"
      sha256 "925bc5afa3ce7aaa488747de9c51e004b4f0631e41f2b12263411fd827197c41"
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
