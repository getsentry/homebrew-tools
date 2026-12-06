class Sentry < Formula
  desc "Sentry command-line tool for error monitoring and debugging"
  homepage "https://cli.sentry.dev"
  version "4.5.0"
  license "FSL-1.1-Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.5.0/sentry-darwin-arm64.gz"
      sha256 "d92661cb4a1bd74004500e291d9e76d948b01354b8327a260fa8a87fc8d9905f"
    elsif Hardware::CPU.intel?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.5.0/sentry-darwin-x64.gz"
      sha256 "58af5f91f7b7a607d65690579a8e2ca27ee5685b47fbb0deaf7fdd12b35a9107"
    else
      raise "Unsupported macOS CPU architecture: #{Hardware::CPU.type}"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.5.0/sentry-linux-arm64.gz"
      sha256 "d9a85bd2b91e390e53c729882eb4df28dac186d00303f890ffb4407d8ca6c8e0"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.5.0/sentry-linux-x64.gz"
      sha256 "7eda82c78dd2df90440e61060ef27f769b2ed5254c31f61cbb65025b20f10fb0"
    else
      raise "Unsupported Linux CPU architecture: #{Hardware::CPU.type} (only 64-bit arm and x86_64 are supported)"
    end
  else
    raise "Unsupported operating system"
  end

  def install
    bin.install Dir["sentry-*"].first => "sentry"
    # The release asset is a bare gzip, so the unpacked binary has no
    # exec bit. Homebrew's cleaner only fixes that after `install`.
    chmod 0755, bin/"sentry"
    # Homebrew-managed completion dirs survive the build sandbox and
    # are cleaned up by `brew uninstall`. Writing into $HOME from
    # post_install does not work: it runs under a throwaway HOME.
    generate_completions_from_executable(bin/"sentry", "cli", "completion")
  end

  def caveats
    <<~EOS
      Shell completions for bash, zsh, and fish are installed by Homebrew.

      To install the Sentry CLI skill for detected AI coding agents, run:
        sentry cli setup --no-modify-path --no-completions

      `sentry cli upgrade` refreshes the skill automatically. After a
      `brew upgrade`, run the command above again.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sentry --version").chomp
  end
end
