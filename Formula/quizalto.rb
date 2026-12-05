class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "68c945f"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v68c945f/quizalto-darwin-arm64"
      sha256 "0636a8ca80f9c1d16da2957a2ed0470ad2488c5d4f1afeeeb2b88b63d4d9bd4b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v68c945f/quizalto-darwin-amd64"
      sha256 "0cfbec84aa09db9b556361ee9c936c3673f3346f886c1d446fba01c01d479bd1"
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
