class Quizalto < Formula
  desc "Quizalto CLI - Interact with the Quizalto API from your terminal"
  homepage "https://www.quizalto.com"
  version "b3dbafb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://www.dev.quizalto.com/assets/cli/vb3dbafb/quizalto-darwin-arm64"
      sha256 "bd215429f8a2152c9d0ac824054df3ba6983b2fe0c43b94274425ba094e2cb24"
    end
    on_intel do
      url "https://www.dev.quizalto.com/assets/cli/vb3dbafb/quizalto-darwin-amd64"
      sha256 "351690199ca90fbfca20c313785f2116edc5398be6909b4b6c1e09d959fe1ec3"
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
