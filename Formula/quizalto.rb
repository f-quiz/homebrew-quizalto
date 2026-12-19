class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "e837588"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/ve837588/quizalto-darwin-arm64"
      sha256 "92464e4dee9d6c1a849c18e19bfd8c720b59de763a45342f801d9564c08c6f94"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/ve837588/quizalto-darwin-amd64"
      sha256 "269c20f2c1b6a20c8cf791b381ca0f8952f11738e70cbf07825b0d15049e0c6a"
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
