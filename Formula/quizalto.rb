class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "4bfb111"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v4bfb111/quizalto-darwin-arm64"
      sha256 "dfd3c7d32a369750a10724794805ea80a19550a4e34e38d205595413bb513677"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v4bfb111/quizalto-darwin-amd64"
      sha256 "52550205c025273a82d8a5281a7c54e3db66fb79994ab8a695245a68c3bf1103"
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
