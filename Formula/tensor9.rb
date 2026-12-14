# Tensor9 CLI - Deploy anywhere with Tensor9
# https://tensor9.com
#
# Install: brew tap tensor9ine/tensor9 && brew trust tensor9ine/tensor9 && brew install tensor9
#          (Homebrew 7+ loads formulae from third-party taps only after `brew trust`)
# Update:  brew upgrade tensor9

class Tensor9 < Formula
  desc "Deploy anywhere with Tensor9 - multi-cloud deployment platform"
  homepage "https://tensor9.com"
  version "2026_12_14_18_44_0cdb1c78"
  license :cannot_represent

  # Multi-architecture support - bundled JRE tar.gz archives
  on_macos do
    on_arm do
      url "https://t9-artifacts-prod-1.s3.us-west-2.amazonaws.com/tensor9_mac_arm64-2026_12_14_18_44_0cdb1c78.tar.gz"
      sha256 "0cdb1c788adf347e4fef26070425bb6fbf2bebcc37ed150beb0f439f7e2a98b9"
    end
    on_intel do
      url "https://t9-artifacts-prod-1.s3.us-west-2.amazonaws.com/tensor9_mac_amd64-2026_12_14_18_44_aaef12b6.tar.gz"
      sha256 "aaef12b6c8f104aeaf27666be9e336fc48e31e130f3ecfa5a0668c9e85f4c5e0"
    end
  end

  on_linux do
    on_arm do
      url "https://t9-artifacts-prod-1.s3.us-west-2.amazonaws.com/tensor9_linux_arm64-2026_12_14_18_44_2c3221fa.tar.gz"
      sha256 "2c3221faa8d6a06b3df3cfbfe23f4322b95e9fa11c59b026ade6785a548dc514"
    end
    on_intel do
      url "https://t9-artifacts-prod-1.s3.us-west-2.amazonaws.com/tensor9_linux_amd64-2026_12_14_18_44_22fc86f7.tar.gz"
      sha256 "22fc86f7f4673ed61f937aaeed2fdcb741be42a11b4bb94d83d64c278b992e37"
    end
  end

  def install
    # The tarball extracts to tensor9-{platform}_{arch}/
    # containing: bin/tensor9, lib/t9min-*.jar, jre/

    # Install entire bundle to libexec (Homebrew convention for private deps)
    libexec.install Dir["*"]

    # Create wrapper script that calls the bundled launcher
    bin.write_exec_script libexec/"bin/tensor9"
  end

  def caveats
    <<~EOS
      tensor9 has been installed with a bundled Java runtime.
      No separate Java installation is required.

      Get started:
        tensor9 --help

      Shell completions (optional):
        tensor9 completion --help

      Configuration is stored in:
        ~/.tensor9/
    EOS
  end

  test do
    assert_match "tensor9", shell_output("#{bin}/tensor9 --help")
  end
end
