cask "applelens" do
  version "1.2.1"
  sha256 "4302b3d0dea312354537de64a5444e7e99ed0ea39db444b2a12c9c0872ece1e8"

  url "https://github.com/Kianuni/AppleLens/releases/download/v#{version}/AppleLens-v#{version}-universal.dmg"
  name "AppleLens"
  desc "Zero-MitM native macOS observability, USB iPhone diagnostics & PCC report suite"
  homepage "https://github.com/Kianuni/AppleLens"

  depends_on macos: ">= :sonoma"

  app "AppleLens.app"
  binary "#{appdir}/AppleLens.app/Contents/MacOS/applelens-cli", target: "applelens"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/AppleLens.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.kianuni.AppleLens.plist",
  ]
end
