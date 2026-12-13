class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "4314852"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v4314852/quizalto-darwin-arm64"
      sha256 "4f2852ed74cd0d0bfb52c75f5fca21157001de5287c5d6e692ec1ff98b3e7107"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v4314852/quizalto-darwin-amd64"
      sha256 "50a4db720e63f7d9b412d31662174cc8c812dfc93360562645d9d52586eda685"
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
