# TEMPLATE — not a published formula.
#
# The `sha256` values below are placeholders (sixty-four zeros). The
# release workflow renders this file from the release's own attested
# `SHA256SUMS` (`bash packaging/bump-from-sums.sh`) and opens a pull
# request against the tap repository with the rendered copy. A formula
# with placeholder digests installs nothing: that is the point — it
# cannot be published by accident.
#
# Tap: feedback-loop-ai/homebrew-tap, file Formula/brokkr.rb.
#
# The formula installs shell completion for bash, zsh and fish: the live
# completer's registration (decision 0119 ruling 2), which the installed
# binary prints itself at install time when `COMPLETE=<shell>` is set and
# no word follows. It offers every verb, flag and fixed value the static
# `brokkr completions <shell>` script offers, and the live values too.
class Brokkr < Formula
  desc "Delivery engine that drives agent seats through a reviewable phase machine"
  homepage "https://github.com/feedback-loop-ai/brokkr"
  version "0.22.1" # brokkr-version
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-arm64.tar.gz"
      sha256 "da84551425a756da4d9e664ed122b46a21c7bc9b2f354e103f9bfb37471dd988" # brokkr-macos-arm64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-x86_64.tar.gz"
      sha256 "4483de2b1ecaa741e9a46857985b22ff8b891ba681c95652e63d9b66ec3d8bb3" # brokkr-macos-x86_64.tar.gz
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-aarch64.tar.gz"
      sha256 "738e3475be334ea28e1667d3c6c4239ca08855ef08f432da80cf0069375c1795" # brokkr-linux-aarch64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-x86_64.tar.gz"
      sha256 "fc03c2fe7d15cd35ebe16739393a14f979051bd19625d3d17f675bc79c6f6e28" # brokkr-linux-x86_64.tar.gz
    end
  end

  # Decision 0019 ruling 9: one binary, and it is `brokkr`. Its
  # completion is the live completer's registration, which names the
  # completer by the path it was run as: this keg's `bin/brokkr`.
  def install
    bin.install "brokkr"
    generate_completions_from_executable(bin/"brokkr", shell_parameter_format: :clap)
  end

  test do
    assert_match "brokkr #{version}", shell_output("#{bin}/brokkr --version")
    assert_match "#{bin}/brokkr", (bash_completion/"brokkr").read
  end
end
