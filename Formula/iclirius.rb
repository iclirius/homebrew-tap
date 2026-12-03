class Iclirius < Formula
  desc "Local-first personal cognitive assistant"
  homepage "https://github.com/iclirius/iclirius-distribution"
  url "https://github.com/iclirius/iclirius-distribution/releases/download/v1.0.0-rc.76/iclirius-1.0.0-rc.76-macos-arm64.tar.gz"
  version "1.0.0-rc.76"
  sha256 "357784f289ab47b5491ec1edf3c9eff5fdbdd17274f213c0ec82343540d6c2db"
  depends_on "python@3.14"

  def install
    payload = buildpath/"iclirius-#{version}"
    manager = payload/"release"/"manager.py"
    wheel = payload/"iclirius_openclaw-1.0.0rc76-py3-none-any.whl"
    root = var/"iclirius"
    operation = if (root/"current").symlink?
      "update"
    else
      "install"
    end

    system formula_opt_bin("python@3.14")/"python3.14", manager, operation,
           "--root", root,
           "--wheel", wheel,
           "--sha256", "e753f8403db5f0065bdd7e5bcfa23934ab84be7e74920cc1c7f4a85dab424a43",
           "--version", version,
           "--lock", payload/"release"/"requirements.lock",
           "--profile", payload/"release"/"daily-memory-disabled.env.example",
           "--wheelhouse", payload/"release"/"wheelhouse"
    bin.install_symlink root/"current"/"bin"/"iclirius"
  end

  def caveats
    <<~EOS
      RC76 is a prerelease, not V1 STABLE. The example profile leaves MEMORY,
      Telegram polling, Council, WRITE/EXECUTE, web access and bulk ingestion
      disabled. It does not migrate existing personal data.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iclirius --version")
  end
end
