class Mort < Formula
  desc "Watch long-running jobs and say when they die, stall or finish"
  homepage "https://github.com/mesubash/mort"
  url "https://github.com/mesubash/mort/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "c0d8180ce654382171c0a40b9d9127a6518033a8c8bbe01329852188afe4f3b2"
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
