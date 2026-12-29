class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "c0a9a10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vc0a9a10/quizalto-darwin-arm64"
      sha256 "11cdf3da01924fa134d474e6f93c9df1481dad792a4813b934324533ed9cb445"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vc0a9a10/quizalto-darwin-amd64"
      sha256 "dae22b60633b07b19cfa3bcd7890beaa07264c57626446e8449cf2478bf445f8"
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
