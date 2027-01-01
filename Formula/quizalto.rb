class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "e90bf64"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/ve90bf64/quizalto-darwin-arm64"
      sha256 "4461276cccd24918e3bd17b0b7262540d68306b4a6d44810de8f750e11020c85"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/ve90bf64/quizalto-darwin-amd64"
      sha256 "288269f1ee7e4191c265bc6f1a3e3b92b9e0ec78c7444104cf193d8713ed78fa"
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
