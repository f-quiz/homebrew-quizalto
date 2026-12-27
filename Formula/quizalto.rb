class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a66bd08"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-arm64"
      sha256 "cb9acddfe40ded706c034f68f1e3699a81cdaafac4c902f20bb237efcdc14344"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-amd64"
      sha256 "151413f4f4f23e7bab06870bf0d1868e887c8ed4447f6a547aa002b4f69aa499"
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
