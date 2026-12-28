class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "cf1e7f4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-arm64"
      sha256 "1614fc4ede1d70e7fbbdfa76542eaa68a9464eacc96c1ddb504280496bb40b38"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-amd64"
      sha256 "305b63e2579c1d0b5b3fdb01ec37659081336e55bccfe190b516d298d373e67b"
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
