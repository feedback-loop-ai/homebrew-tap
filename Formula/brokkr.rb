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
  version "0.20.0" # brokkr-version
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-arm64.tar.gz"
      sha256 "58f9d0647799985f1112c5d0ce67772437e1ea92b98ad9e13365cc420d824837" # brokkr-macos-arm64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-macos-x86_64.tar.gz"
      sha256 "a7c0bab47715153fd44997d4f613177d5e434b8514c375a93083229082105366" # brokkr-macos-x86_64.tar.gz
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-aarch64.tar.gz"
      sha256 "b8f511e9c03ea0629623f2bc05acfbe6325d7189708db7a3d945e21bd2ba861b" # brokkr-linux-aarch64.tar.gz
    end
    on_intel do
      url "https://github.com/feedback-loop-ai/brokkr/releases/download/v#{version}/brokkr-linux-x86_64.tar.gz"
      sha256 "45eadbac39f56f760322b8d167ebb4b736eff60979b937b67f69cac8874522ee" # brokkr-linux-x86_64.tar.gz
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
