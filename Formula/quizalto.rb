class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "06a2dfe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v06a2dfe/quizalto-darwin-arm64"
      sha256 "edf0b69971c8728b86f3f0ee377c9ba5bd6678db0d9a9dd82132c8e89f6a340b"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v06a2dfe/quizalto-darwin-amd64"
      sha256 "1a2ef643ba4dc6bf96b7b5552802737b80497e7d96650c20138a9252244c247f"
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
