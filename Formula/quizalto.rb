class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7df9e27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-arm64"
      sha256 "db0dcb1437aca14f983a8a83bf21ebb54e860826bc1bfc49b2c6ac362b9fc114"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v7df9e27/quizalto-darwin-amd64"
      sha256 "ed50cb2a13b26a65ea25592b19c604e3fcf182a090f907e3cb23117dae7133f1"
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
