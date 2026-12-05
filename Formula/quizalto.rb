class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "1251fc2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v1251fc2/quizalto-darwin-arm64"
      sha256 "f4d745eabbe8be2779b83998b5800816de2675759251ceacc822a40ad64c8229"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v1251fc2/quizalto-darwin-amd64"
      sha256 "002e7d3a1f738bb4434cf0350d5907438c4350956ae98db0215c63612d25b7df"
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
