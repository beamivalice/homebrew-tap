class SushiAT1 < Formula
  desc "LLM inference server for Apple Silicon (1.x legacy branch, side-by-side as sushi1)"
  homepage "https://github.com/beamivalice/sushi"
  url "https://github.com/beamivalice/sushi/releases/download/v1.11.2/sushi-bin-macos-arm64.tar.gz"
  sha256 "c2ca20192ddb20eb2917ee4469984d9231edc72054732ef9be3ae68cea81b4c5"
  license all_of: ["MIT", "Apache-2.0", "BSD-3-Clause"]

  depends_on arch: :arm64
  # The binary needs macOS 26.2; Homebrew's requirement only resolves to a major version.
  depends_on macos: :tahoe

  # The release tree loads its dylibs and mlx.metallib relative to itself; keep their @rpath IDs.
  preserve_rpath

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"sushi" => "sushi1"
    # The menu bar app ships in the tarball from 1.5.0 on.
    bin.install_symlink libexec/"sushibar" => "sushibar1" if (libexec/"sushibar").exist?
  end

  test do
    assert_match "sushi #{version}", shell_output("#{bin}/sushi1 --version")
    assert_match "--port", shell_output("#{bin}/sushibar1 --help") if (bin/"sushibar1").exist?
  end
end
