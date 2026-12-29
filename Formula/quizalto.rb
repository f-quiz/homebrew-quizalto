class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7fad61d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v7fad61d/quizalto-darwin-arm64"
      sha256 "84aac89abcb6a3cf1cba39515503acd6cac0dd2b329fa18aac7331a5eff540fa"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v7fad61d/quizalto-darwin-amd64"
      sha256 "e7d6a365e8a68401816d4b8194d9c0b904d1869d25eaf780ca8ed2c8a36b8496"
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
