class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "8812af8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/v8812af8/quizalto-darwin-arm64"
      sha256 "b100d2177e53884215f08bffd15fb1cd2bfbf799796bd6836f6fa267eba60b15"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/v8812af8/quizalto-darwin-amd64"
      sha256 "857f073f432ceba9bf3ab45a4df1c4d3686178f05d624fe35113b8cf48874116"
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
