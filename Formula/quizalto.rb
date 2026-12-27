class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a66bd08"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-arm64"
      sha256 "284facf6cd3279c0a332114c64aa6335777124126643d47def032c5fe8f9969b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-amd64"
      sha256 "e9ae03d862a7cc7664dd22cd5e8005b4e8bd81463c5c22a3a8049b6712eb2296"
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
