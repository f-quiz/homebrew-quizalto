class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "872f2ec"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v872f2ec/quizalto-darwin-arm64"
      sha256 "4018f093fa07e4d41e0ed87f6f903617b2519c6627dbcb785ec968f1079710ac"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v872f2ec/quizalto-darwin-amd64"
      sha256 "e61b13841282b3f3db8bda19e693a0f98ceded0746b5ad8f8a5b1059bee5a25b"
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
