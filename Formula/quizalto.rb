class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "39b8d14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-arm64"
      sha256 "e5bf69eddf2d848f63de40811c1350615457afadaaec20ea6840e2cf3351b284"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-amd64"
      sha256 "48a6d8e797909a4f02a49f38906ddef63c915968607f102bf1f51440a912dca3"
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
