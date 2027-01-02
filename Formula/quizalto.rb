class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "ea8bb16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vea8bb16/quizalto-darwin-arm64"
      sha256 "0e341807d375f086f48a0888666511ebc25d9b93fe0ac01400d78f92034f6b7b"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vea8bb16/quizalto-darwin-amd64"
      sha256 "1b1013bd6f8e453f81469907764c3fdfe5d39fb1affee617ad2911f7781f8cba"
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
