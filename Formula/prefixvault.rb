class Prefixvault < Formula
  desc "Manage Steam compatdata (Proton prefixes) with real game names"
  homepage "https://github.com/preciziei/steamcompat"
  url "https://github.com/preciziei/steamcompat/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "ce7e16b1fe9c976d81b18ef339487e480c660bae4af7d51a0f8af060e9bfb91e"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "qt"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "prefixvault #{version}", shell_output("#{bin}/prefixvault --version")
    (testpath/"steamapps/compatdata/12345/pfx").mkpath
    (testpath/"steamapps/appmanifest_12345.acf").write <<~ACF
      "AppState"
      {
        "appid"  "12345"
        "name"   "Test Game"
      }
    ACF
    output = shell_output("#{bin}/prefixvault --offline --dir #{testpath}/steamapps/compatdata list")
    assert_match "Test Game", output
  end
end
