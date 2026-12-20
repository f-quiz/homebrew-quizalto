class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "562b1f4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.quizalto.com/assets/cli/v562b1f4/quizalto-darwin-arm64"
      sha256 "3c43ecfd566a529bc5ee7a1be016d95252cd82c1883aa065fe2c92a884a9ab51"
    end
    on_intel do
      url "https://www.quizalto.com/assets/cli/v562b1f4/quizalto-darwin-amd64"
      sha256 "03fceb27a1c6baad6604d07578b271c317cab255ef87460a61615d71a72671f0"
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
