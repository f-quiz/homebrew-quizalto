class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "b954ccb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vb954ccb/quizalto-darwin-arm64"
      sha256 "f0ad2fc56442cd6df03321480794ccabd67bad046269848b60588a7ba2848c8b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vb954ccb/quizalto-darwin-amd64"
      sha256 "086b900e09479bf86eaf0bf3f7937b4b0b4153e521a1d2a5c8a46bf010399aff"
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
