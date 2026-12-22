class Soundscope < Formula
  desc "TUI for real-time analysis of audio files, system audio, and microphone input"
  homepage "https://github.com/bananaofhappiness/soundscope"
  url "https://github.com/bananaofhappiness/soundscope/releases/download/v1.13.0/soundscope-macOS-arm64.tar.gz"
  sha256 "c02015355eddb7f8f1700f56289bcc7063bc602fcd92dcd3030e19fd9e588a28"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/bananaofhappiness/soundscope/releases/download/v1.13.0/soundscope-macOS-x86_64.tar.gz"
      sha256 "41f917e3467ca392091af2f993cda53d6744e8a0c942de0d53a780260e2df74f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bananaofhappiness/soundscope/releases/download/v1.13.0/soundscope-Linux-gnu-x86_64.tar.gz"
      sha256 "5ec3ec3770ae24f9162d2077e9c2d4ee9ac377e14be11993a3fe7e796aaea618"
    end

    on_arm do
      url "https://github.com/bananaofhappiness/soundscope/releases/download/v1.13.0/soundscope-Linux-gnu-arm64.tar.gz"
      sha256 "63d74f06de839f0986aa7f69789cfdd455540793b4ac8ad852b1fd2c367b4f82"
    end
  end

  def install
    bin.install "soundscope"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/soundscope --version")
  end
end
