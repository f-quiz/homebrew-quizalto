class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "1834dee"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v1834dee/quizalto-darwin-arm64"
      sha256 "3153918e50c5d4d8e09fd44f342a7cfc02bc2cfb1b894ed322c432e55fa1d828"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v1834dee/quizalto-darwin-amd64"
      sha256 "c9b2c755f754c2675110adf6c707544c72b963189a89e13635ad3c44609dcb38"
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
