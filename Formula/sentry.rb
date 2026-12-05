class Sentry < Formula
  desc "Sentry command-line tool for error monitoring and debugging"
  homepage "https://cli.sentry.dev"
  version "4.4.0"
  license "FSL-1.1-Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.4.0/sentry-darwin-arm64.gz"
      sha256 "92ec9aa3fd0735f138e9f49be6f287d8f8e0810f59274fb64819a05de417ee5e"
    elsif Hardware::CPU.intel?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.4.0/sentry-darwin-x64.gz"
      sha256 "bdfaf0594a4baca8be24f38422e46d9d4a3296989eb87b901cd5bb6c04a78afb"
    else
      raise "Unsupported macOS CPU architecture: #{Hardware::CPU.type}"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.4.0/sentry-linux-arm64.gz"
      sha256 "101ed9d8590d00fa22d244d51215bc153c77236858e9db9d9cbf74946a5f8c1e"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.4.0/sentry-linux-x64.gz"
      sha256 "504c8d09fcb59522a8d653eabe223bc45142cad5c899c8ff93eb554587198fa9"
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
