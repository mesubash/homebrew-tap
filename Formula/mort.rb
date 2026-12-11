# Homebrew formula. Lives in github.com/mesubash/homebrew-tap as Formula/mort.rb; see docs/RELEASE.md.
# mort is plain Python with no dependencies, so the package is copied and run with Homebrew's Python.
class Mort < Formula
  desc "Watch long-running jobs and say when they die, stall or finish"
  homepage "https://github.com/mesubash/mort"
  url "https://github.com/mesubash/mort/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "8d251ee65557a540ae225b73eb8f2bc8ffeb5bbcda6ad6686822deb2c8e1240a"
  license "MIT"

  depends_on "python@3.14"

  def install
    libexec.install "mort"
    (bin/"mort").write <<~EOS
      #!/bin/bash
      PYTHONPATH="#{opt_libexec}" exec "#{Formula["python@3.14"].opt_bin}/python3.14" -m mort "$@"
    EOS
  end

  test do
    assert_match "mort #{version}", shell_output("#{bin}/mort --version")
  end
end
