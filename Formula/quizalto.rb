class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "cf1e7f4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-arm64"
      sha256 "c39dece6802655d2ec10ddb00dd5a6779aaf67f718c3f2f982ab702cfd195fc8"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vcf1e7f4/quizalto-darwin-amd64"
      sha256 "ea3e12c24a0eca85b71627dd48d5e69cc5ad8df66ca67842b65905771687a565"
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
