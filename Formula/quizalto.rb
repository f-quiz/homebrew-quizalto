class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a8c583a"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va8c583a/quizalto-darwin-arm64"
      sha256 "bdb8879978c8a3bca5d198b2f689ed53840bd86c8fbe92c543751bfac2653ff8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va8c583a/quizalto-darwin-amd64"
      sha256 "de4b2231d0f2df872ff847dbfa66a84f5e9a474f3da8fcec819a3da289a5efb9"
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
