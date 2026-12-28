class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a0bc017"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va0bc017/quizalto-darwin-arm64"
      sha256 "ce6713b5eab88eb5bc929f5443d046a41fd0691d632f3bf3ff793ab71daba8a0"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va0bc017/quizalto-darwin-amd64"
      sha256 "0c1e333e2981ab910f62348906440d48b7321facdf7af22fab1db080b9b43e2b"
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
