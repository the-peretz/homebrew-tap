class SkillShare < Formula
  desc "Install verified skills from a Skill-Share deployment"
  homepage "https://github.com/the-peretz/Skill-Share"
  url "https://github.com/the-peretz/Skill-Share/releases/download/v0.4.0/skill_share_client-0.4.0-py3-none-any.whl", using: :nounzip
  version "0.4.0"
  sha256 "e8d84644e1ceac2ae751e629400c6defad68a0e6facc5333f0d6321da959105f"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-index", "--no-deps", Dir["*.whl"].fetch(0)
    bin.install_symlink libexec/"bin/skill-share"
  end

  test do
    assert_equal "skill-share 0.4.0", shell_output("#{bin}/skill-share --version").strip
  end
end
