class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "c62c2b5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/vc62c2b5/quizalto-darwin-arm64"
      sha256 "2574d326d1bdc17e6229210cae27a49f050d5ba11236efd7f7d748501a6b6315"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/vc62c2b5/quizalto-darwin-amd64"
      sha256 "9ffae6973b7a7631b44b0a14304e678bfd38d2d78a58e5088eddd3db83ecf754"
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
