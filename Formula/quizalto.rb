class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "4ee2051"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v4ee2051/quizalto-darwin-arm64"
      sha256 "200a78f0b700455cb4595a83f87210f20f16f06548e46648b2a720b576bfe2f1"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v4ee2051/quizalto-darwin-amd64"
      sha256 "4d948ada9e7005b4e5cd47a62b43bcad4b83e83df517913d7f1d7f8e25591465"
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
