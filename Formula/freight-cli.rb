class FreightCli < Formula
  desc "Move files to and from Android devices in the terminal"
  homepage "https://vlatkod.github.io/freight-commander/"
  url "https://github.com/vlatkod/freight-commander/releases/download/v1.0.1/freight-cli-1.0.1.zip"
  sha256 "bc1b987eb94ac28363e5f70b07698e7e700bd4618e1d36ec2ee5dd796aa9302c"
  license "MPL-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "freight"
    # The old name, for one release. It says what it is called now.
    bin.install_symlink "freight" => "ferry"
    zsh_completion.install "completions/_freight"
    bash_completion.install "completions/freight.bash" => "freight"
    fish_completion.install "completions/freight.fish"
    man1.install Dir["man/*.1"]
    prefix.install "Licenses.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/freight --version")
  end
end
