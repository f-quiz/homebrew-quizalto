class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "4040f49"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v4040f49/quizalto-darwin-arm64"
      sha256 "d899bcd87c9d889513c123c4776534aae3e97e19af607832017b89757599ab1a"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v4040f49/quizalto-darwin-amd64"
      sha256 "b87a8b671400a8b4cc13ba98e244c440b74e9ad6ef46a3074c5307715c8aa152"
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
