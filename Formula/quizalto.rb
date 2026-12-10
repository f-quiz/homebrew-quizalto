class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "7ba864d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v7ba864d/quizalto-darwin-arm64"
      sha256 "2352666bae68d1eddd40601bba32347bea7047cd0263929bdbc74eaa19c2a561"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v7ba864d/quizalto-darwin-amd64"
      sha256 "cbd546144eed568f125d96e305eca0a26452316b0ca20e04c8413b2a8271d514"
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
