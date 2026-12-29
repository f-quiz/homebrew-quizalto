class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7fad61d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v7fad61d/quizalto-darwin-arm64"
      sha256 "f53ffccb66455a1b62f68dfa9b722c8e8e0af64a89249dfc3e0c374adc63352b"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v7fad61d/quizalto-darwin-amd64"
      sha256 "9f81b0624761fcd9fce9fbc4d282c7af41f20a2346e42a11d01816fc8ee8d6c2"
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
