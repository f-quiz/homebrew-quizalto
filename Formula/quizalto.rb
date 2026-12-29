class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "aa0e613"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vaa0e613/quizalto-darwin-arm64"
      sha256 "c84468dc8f408470a068ac6fd48c2ab3439aa4bf480c72d727edf644b928aabd"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vaa0e613/quizalto-darwin-amd64"
      sha256 "00ce56c3388dad124c5024ea158235724182a1e2f9e0be3fcccb10c54006eea7"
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
