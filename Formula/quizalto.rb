class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7bca6e1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7bca6e1/quizalto-darwin-arm64"
      sha256 "147171525abc5e5a6806b11e31f65c9bfdee21761df66223c964d210bea524f9"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7bca6e1/quizalto-darwin-amd64"
      sha256 "b45267c898457a85211a61e1174a82b100a07e22a547f57cfd7f63b78c53e681"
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
