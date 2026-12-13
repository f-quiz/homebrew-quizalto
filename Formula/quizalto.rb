class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "f839a05"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vf839a05/quizalto-darwin-arm64"
      sha256 "90010eba42c473022394daaa3ec78196e7a60812e6a0910a54e3abbd815c5424"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vf839a05/quizalto-darwin-amd64"
      sha256 "ccdd9b3910d8e939d7bc6701ec1f2a70cc0e5da360a27426bb4df6718a08d8b0"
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
