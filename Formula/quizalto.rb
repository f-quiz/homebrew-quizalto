class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7df9e27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-arm64"
      sha256 "5f7f6724d96154cdcf6c5d18ee5b26dae1d9b339cbd5aec8b13534a7f10c6bc3"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-amd64"
      sha256 "7a29ad08fce1783f372ffc36eb115859669187f27b437bbd4bb09b735d6f7754"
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
