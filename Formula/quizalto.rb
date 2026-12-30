class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7498eb2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7498eb2/quizalto-darwin-arm64"
      sha256 "c271facb9d4861a61d0861f7554bc42eca3c829c9022a9a2114ae92684be819d"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7498eb2/quizalto-darwin-amd64"
      sha256 "d9621793861aed8d27de4514a858b51f8f0dd9f6c72b818bf9e2f56425c25bbe"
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
