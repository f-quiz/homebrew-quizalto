class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "cf1e7f4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-arm64"
      sha256 "8858e8c3aceef34d443b25c6e014898c18a4cd8fd37ef3ffd91368159664cc74"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-amd64"
      sha256 "ef28cbb214f425897fcf0fd289078a39faf05e9eead5c6361ec5bd7ba20d5a9f"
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
