class Mort < Formula
  desc "Watch long-running jobs and say when they die, stall or finish"
  homepage "https://github.com/mesubash/mort"
  url "https://github.com/mesubash/mort/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "d51f92c04de17ffc2802fd792b0a0bc18bcfb767978b56eb49c777d92654056b"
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
