class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "157015b"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v157015b/quizalto-darwin-arm64"
      sha256 "dca91747243a001c09a76b5e0bcb95d4f397c09848d1ef820b9f02b45f38c95e"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v157015b/quizalto-darwin-amd64"
      sha256 "dcb282dff95d94148d72af0fa9fa7e66a3f54b50e68e4551dc01edd265baed59"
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
