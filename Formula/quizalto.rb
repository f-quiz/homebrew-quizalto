class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "2739b04"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v2739b04/quizalto-darwin-arm64"
      sha256 "6b6426c64c21ea4b370f5f0a402753686620f8c16ab7aec2b913be9be61a627a"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v2739b04/quizalto-darwin-amd64"
      sha256 "7f32b006ab4db161acadb89942812d44ccb4f768dda8eeba506e4c28baaa9fd0"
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
