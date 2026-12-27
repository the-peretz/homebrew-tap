class SkillShare < Formula
  desc "Install verified skills from a Skill-Share deployment"
  homepage "https://github.com/the-peretz/Skill-Share"
  url "https://github.com/the-peretz/Skill-Share/releases/download/v0.3.1/skill_share-0.3.1-py3-none-any.whl", using: :nounzip
  version "0.3.1"
  sha256 "1f5e77c6dbc880bb6a7630b618d07a7bb7dc5480e90e115d2a6ddd6589fabb7b"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-index", "--no-deps", Dir["*.whl"].fetch(0)
    bin.install_symlink libexec/"bin/skill-share"
  end

  test do
    assert_equal "skill-share 0.3.1", shell_output("#{bin}/skill-share --version").strip
  end
end
