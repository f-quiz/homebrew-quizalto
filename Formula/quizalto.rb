class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "ea2d62c"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vea2d62c/quizalto-darwin-arm64"
      sha256 "20818acd26181a26318c5d4a2a398769491b5f8a886e588346637e71201e4d5e"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vea2d62c/quizalto-darwin-amd64"
      sha256 "593ee87fabbadb91e096cea8571cc16b7fd89a81af2e4b74740d2bf9dfeb780b"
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
