class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "39b8d14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-arm64"
      sha256 "119a98a66be032c6b6a12e54daa15aa6a13522175e47a1fc0717a1cd8fb073b0"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-amd64"
      sha256 "246bc7494f33321c8099484a2a0e0168f5db27ca2a431a22f7088fb1becae4ff"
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
