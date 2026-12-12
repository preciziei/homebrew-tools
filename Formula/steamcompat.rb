class Steamcompat < Formula
  desc "Manage Steam compatdata (Proton prefixes) with real game names"
  homepage "https://github.com/preciziei/steamcompat"
  url "https://github.com/preciziei/steamcompat/archive/refs/tags/v2.0.2.tar.gz"
  sha256 "420fc4b8442c2107367d0a7688ddcd4e2a34f5a8b6507e169a45591507bbf22f"
  license "MIT"

  depends_on "rust" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "fontconfig"
    depends_on "libxkbcommon"
    depends_on "wayland"
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "steamcompat #{version}", shell_output("#{bin}/steamcompat --version")
    (testpath/"steamapps/compatdata/12345/pfx").mkpath
    (testpath/"steamapps/appmanifest_12345.acf").write <<~ACF
      "AppState"
      {
        "appid"  "12345"
        "name"   "Test Game"
      }
    ACF
    output = shell_output("#{bin}/steamcompat --offline --dir #{testpath}/steamapps/compatdata list")
    assert_match "Test Game", output
  end
end
