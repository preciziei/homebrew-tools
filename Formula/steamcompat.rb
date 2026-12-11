class Steamcompat < Formula
  desc "Manage Steam compatdata (Proton prefixes) with real game names"
  homepage "https://github.com/preciziei/steamcompat"
  url "https://github.com/preciziei/steamcompat/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "834ff062e54f96d95f94dee5e02f96d6cbd2262a429b753b4b647acf5e6486eb"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "steamcompat"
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
