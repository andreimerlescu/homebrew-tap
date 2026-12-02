cask "toktail" do
  version "0.0.2"
  sha256 "9d5b899ef8150f6dcf4909f4f4302a3138b4ed04c055559c0d9f3b81a57070b2"

  url "https://github.com/playandprosper/toktail/releases/download/v#{version}/Toktail-#{version}-macos-universal.zip"
  name "Toktail"
  desc "Local AI token counter with Pip the Token Fox in your menu bar"
  homepage "https://github.com/playandprosper/toktail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Toktail.app"
  binary "#{appdir}/Toktail.app/Contents/MacOS/Toktail", target: "toktail"

  zap trash: [
    "~/Library/Application Support/Toktail",
    "~/Library/LaunchAgents/com.playandprosper.toktail.plist",
    "~/Library/Logs/Toktail",
  ]
end
