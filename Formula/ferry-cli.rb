class FerryCli < Formula
  desc "Move files to and from Android devices in the terminal"
  homepage "https://vlatkod.github.io/ferry-commander/"
  url "https://github.com/vlatkod/ferry-commander/releases/download/v1.0.0/ferry-cli-1.0.0.zip"
  sha256 "732ae531c2e1579d5e7a9a15ab9a48390c9704624b09e1a360b92af81a4235cb"
  license "MPL-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "ferry"
    zsh_completion.install "completions/_ferry"
    bash_completion.install "completions/ferry.bash" => "ferry"
    fish_completion.install "completions/ferry.fish"
    man1.install Dir["man/*.1"]
    prefix.install "Licenses.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferry --version")
  end
end
