class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "f70dc4d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vf70dc4d/quizalto-darwin-arm64"
      sha256 "47f9cc11bd1d0d81144af66f144ec9bada29373fca0745458083e62312593238"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vf70dc4d/quizalto-darwin-amd64"
      sha256 "fbf182d4c63487a925eb5a1415644728acf9ba3b8e0f3120e752e4f34be5d4d6"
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
