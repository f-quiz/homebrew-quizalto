class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "84c819b"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v84c819b/quizalto-darwin-arm64"
      sha256 "21f901d9b311ab01906055f0b28bdbb19001bbf0c81dd4e68dfa9cae6f7eecf4"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v84c819b/quizalto-darwin-amd64"
      sha256 "9ae8e83d7664902c4dc623494e9ce598756b5c737a18c7afbaa1336995a38b8a"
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
