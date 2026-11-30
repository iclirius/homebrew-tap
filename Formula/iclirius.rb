class Iclirius < Formula
  desc "Local-first personal cognitive assistant"
  homepage "https://github.com/iclirius/iclirius-distribution"
  url "https://github.com/iclirius/iclirius-distribution/releases/download/v1.0.0-rc.74/iclirius-1.0.0-rc.74-macos-arm64.tar.gz"
  version "1.0.0-rc.74"
  sha256 "c29522a63da7d1029484ae88936f3de2346fd713453f0a7bd2b50db45f3e56f4"
  depends_on "python@3.14"

  def install
    payload = buildpath/"iclirius-#{version}"
    manager = payload/"release"/"manager.py"
    wheel = payload/"iclirius_openclaw-1.0.0rc74-py3-none-any.whl"
    root = var/"iclirius"
    operation = if (root/"current").symlink?
      "update"
    else
      "install"
    end

    system formula_opt_bin("python@3.14")/"python3.14", manager, operation,
           "--root", root,
           "--wheel", wheel,
           "--sha256", "e0940bdd247de8c1902ded56ae452f1c2601a755086e9db2d2dbc6bb1a41c37c",
           "--version", version,
           "--lock", payload/"release"/"requirements.lock",
           "--profile", payload/"release"/"daily-memory-disabled.env.example",
           "--wheelhouse", payload/"release"/"wheelhouse"
    bin.install_symlink root/"current"/"bin"/"iclirius"
  end

  def caveats
    <<~EOS
      This prepared profile keeps historical MEMORY, Telegram, Council,
      WRITE/EXECUTE and external model escalation disabled. It does not
      migrate production data. Review release limitations before enabling
      any additional service or data store.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iclirius --version")
  end
end
