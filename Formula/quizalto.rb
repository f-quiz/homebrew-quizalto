class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "931cec9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v931cec9/quizalto-darwin-arm64"
      sha256 "089730ba89f60c111ff83d27c13f59386e480dd53460d760aeafe34f9adc7128"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v931cec9/quizalto-darwin-amd64"
      sha256 "17c22bf40853c2190867a3dc13d89b608bcb60a368faf2240ee63616fe4a16fd"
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
