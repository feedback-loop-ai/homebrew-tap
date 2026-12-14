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
  version "0.19.0" # brokkr-version
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-arm64.tar.gz"
      sha256 "337d676692d8799ff7b9ae1eeb7948ef6981ef6d4a0e6e4d797d76351238e251" # brokkr-macos-arm64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-x86_64.tar.gz"
      sha256 "43a9ce23de3c1cbe4c9b2549a911e09ee321d84036834876b84af817c97b4a3e" # brokkr-macos-x86_64.tar.gz
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-aarch64.tar.gz"
      sha256 "38b103c0769f2e49570b75521a6be84befaf06a4dffd798ce6612fb24fa9b04e" # brokkr-linux-aarch64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-x86_64.tar.gz"
      sha256 "4da2c1a7d35b9ef5dd5f6dba60dde8ed9ec4275f077853bf9513441da610ba44" # brokkr-linux-x86_64.tar.gz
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
