class Leveler < Formula
  desc "Local-first coding agent CLI: terminal UI, typed tools, resumable sessions"
  homepage "https://github.com/dengmengmian/CodeLeveler"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dengmengmian/CodeLeveler/releases/download/v1.0.30/leveler-v1.0.30-aarch64-apple-darwin.tar.gz"
      sha256 "c9175ba4a04b16fe3d38761716dd271f6f371ffce95b4cd8f0174018a3b778f3"
    else
      url "https://github.com/dengmengmian/CodeLeveler/releases/download/v1.0.30/leveler-v1.0.30-x86_64-apple-darwin.tar.gz"
      sha256 "43d33cb4c13b8bf4ade155638cf10f9f05c4865ca4e2e7b28874e01a70594c84"
    end
  end

  on_linux do
    on_arm do
      # No linux-aarch64 artifact is published yet. Homebrew validates every
      # platform branch and rejects the tap when one has no URL, so this branch
      # names the artifact it would use; `fetch` then fails there with a plain
      # 404 instead of taking the whole tap down.
      url "https://github.com/dengmengmian/CodeLeveler/releases/download/v1.0.30/leveler-v1.0.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 :no_check
    end
    on_intel do
      url "https://github.com/dengmengmian/CodeLeveler/releases/download/v1.0.30/leveler-v1.0.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dff9a178afffe705d0c82fe4ef0548fcf2efdf85d78606a49737f9f2a57d0fd8"
    end
  end

  def install
    bin.install "leveler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leveler --version")
  end
end
