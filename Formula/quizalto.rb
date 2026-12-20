class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "33b27de"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v33b27de/quizalto-darwin-arm64"
      sha256 "70f82a09c8a2e9050c696b23a296df8c733d220b823a9c4ece98683600a04441"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v33b27de/quizalto-darwin-amd64"
      sha256 "a6d2181b911b6796b45ba32b61f5a006d556afd54c4c0695fa1b9e933a30bbfd"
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
