class Mort < Formula
  desc "Watch long-running jobs and say when they die, stall or finish"
  homepage "https://github.com/mesubash/mort"
  url "https://github.com/mesubash/mort/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "960a3f11f96412cae4a4c6b700761d580ac79eb440ade8611704f89980a91923"
  license "MIT"

  depends_on "python@3.14"

  def install
    libexec.install "mort"
    (bin/"mort").write <<~EOS
      #!/bin/bash
      PYTHONPATH="#{libexec}" exec "#{Formula["python@3.14"].opt_bin}/python3.14" -m mort "$@"
    EOS
  end

  test do
    assert_match "mort #{version}", shell_output("#{bin}/mort --version")
  end
end
