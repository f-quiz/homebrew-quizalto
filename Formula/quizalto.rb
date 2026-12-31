class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "39b8d14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-arm64"
      sha256 "71d30d7eaca2819c8489f5a5a1866ec5c5d80aee7a000e53744c43c91778e1d7"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v39b8d14/quizalto-darwin-amd64"
      sha256 "8dec2114567e255817cb6fbe4a4dd2aa9c1829df2ae75375b1c3e778a3822275"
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
