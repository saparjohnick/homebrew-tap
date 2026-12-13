# frozen_string_literal: true

class AgentsControl < Formula
  desc "Control iTerm2/tmux terminals and AI coding agents from Telegram"
  homepage "https://github.com/saparjohnick/agents_control"
  url "https://rubygems.org/downloads/agents_control-0.6.1.gem"
  sha256 "5a0c3739019bf998becba21250081acd252be6093fdd236b4536289e85b69e70"
  license "Apache-2.0"

  depends_on "ruby"
  on_linux do
    depends_on "libsecret"
  end

  def install
    ENV["GEM_HOME"] = libexec
    ENV["GEM_PATH"] = libexec

    system Formula["ruby"].opt_bin/"gem", "install", cached_download,
           "--no-document", "--install-dir", libexec

    (bin/"agents_control").write_env_script(
      libexec/"bin/agents_control",
      GEM_HOME: libexec,
      GEM_PATH: libexec,
      PATH: "#{Formula["ruby"].opt_bin}:$PATH"
    )
  end

  def caveats
    <<~EOS
      Run interactive setup in your terminal to link your Telegram bot:
        agents_control setup

      Verify your environment and hook wiring:
        agents_control doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agents_control version")
  end
end
