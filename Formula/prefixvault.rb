class Prefixvault < Formula
  desc "Manage Steam compatdata (Proton prefixes) with real game names"
  homepage "https://github.com/preciziei/steamcompat"
  url "https://github.com/preciziei/PrefixVault/archive/refs/tags/v2.1.2.tar.gz"
  sha256 "bbfe691efb894874de8c20c42caabd5150968ac152d5b5e9cd2761b6752a5659"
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
