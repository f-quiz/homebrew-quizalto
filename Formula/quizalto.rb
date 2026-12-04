class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "c31d923"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vc31d923/quizalto-darwin-arm64"
      sha256 "775348e2e8b942b7a3270b695c9700ca1da86b30e7856557ec2d64833c1aad95"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vc31d923/quizalto-darwin-amd64"
      sha256 "16465b9dd84dd78102c94d5bd104525285cd1c13f57502aadae3d74b62d5b4dd"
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
