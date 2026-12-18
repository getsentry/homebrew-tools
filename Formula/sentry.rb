class Sentry < Formula
  desc "Sentry command-line tool for error monitoring and debugging"
  homepage "https://cli.sentry.dev"
  version "4.9.0"
  license "FSL-1.1-Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.9.0/sentry-darwin-arm64.gz"
      sha256 "bd497f96dae91de54e0693d3c5ac7f42a56100a75efddc35872b80a5cec8debc"
    elsif Hardware::CPU.intel?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.9.0/sentry-darwin-x64.gz"
      sha256 "a4a224c0f90d90dcc175a29bd73a11d8f00319593d4594c2f2638e011af26bc9"
    else
      raise "Unsupported macOS CPU architecture: #{Hardware::CPU.type}"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.9.0/sentry-linux-arm64.gz"
      sha256 "b2e0fee40fa6ce24ffca3d43e6479a35ecdb0f66014beabdd4359b123780a34a"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/getsentry/toolkit/releases/download/cli@4.9.0/sentry-linux-x64.gz"
      sha256 "a4bdf23214d962df0989ca28d7b0df44bc7f26f93f687595e5235788646cccc8"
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
    # Run as `sentry-cli`, the binary runs as `sentry` and warns that
    # the command is now `sentry`, so v3 scripts don't get "command
    # not found".
    bin.install_symlink "sentry" => "sentry-cli" unless other_sentry_cli?
  end

  # Another `sentry-cli`, such as sentry-cli@3's, keeps working: a
  # shim would shadow it on PATH, and its link would conflict with
  # the shim's, which leaves `sentry` unlinked. This formula's own
  # shim from an earlier version does not count.
  def other_sentry_cli?
    cellar = "#{HOMEBREW_CELLAR.realpath}/#{name}/"
    [HOMEBREW_PREFIX/"bin", *ORIGINAL_PATHS].any? do |dir|
      cli = dir/"sentry-cli"
      cli.exist? && !cli.realpath.to_s.start_with?(cellar)
    end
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
    if (bin/"sentry-cli").exist?
      output = shell_output("#{bin}/sentry-cli --version 2>&1")
      assert_match version.to_s, output
      assert_match "sentry-cli is now sentry", output
    end
  end
end
