class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "8c8d8d0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v8c8d8d0/quizalto-darwin-arm64"
      sha256 "67f16bf51dba092bd9f3b19e6dab2e51d18cefbc45824eafbfebac37adbe5eb8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v8c8d8d0/quizalto-darwin-amd64"
      sha256 "bb9e9dc123ef5903595590762329735c97ed4ce60af5eeb27441a782eced86b3"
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
