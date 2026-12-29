class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7ebd037"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7ebd037/quizalto-darwin-arm64"
      sha256 "ded8f858f8b07a047b248342d86c407af3b765230e1701800b38a2ffb03a722a"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7ebd037/quizalto-darwin-amd64"
      sha256 "5737f4c103767fe847d66351ae1e3abeb68a3c05565004d7e62c4d332266e2ad"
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
