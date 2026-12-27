class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "a66bd08"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-arm64"
      sha256 "506df7589d16144dca10e9cf1a80e5ec4c5e22ce5a4d8c582ad679cd3a09f163"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/va66bd08/quizalto-darwin-amd64"
      sha256 "8ee24c7be346a87537d3af2556dff07871a5939f26c9fe094bd641295e83aa6f"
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
