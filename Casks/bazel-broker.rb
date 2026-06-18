# Homebrew cask for the Bazel Broker menu-bar app.
# Install:  brew install --cask papanton/tap/bazel-broker
cask "bazel-broker" do
  version "0.1.1"
  sha256 "dc20c06d0e44ebc50f7dc1d5466eb5e0dab5efa73de40a0335ab8386f83cf67b"

  url "https://github.com/papanton/bazel-broker/releases/download/v#{version}/BrokerMenuBar-#{version}.zip"
  name "Bazel Broker"
  desc "Local control + observability for Bazel iOS builds across worktrees"
  homepage "https://github.com/papanton/bazel-broker"

  # Ad-hoc/unsigned is fine: brew strips the quarantine bit on install, so the app
  # launches without a Gatekeeper prompt. (Drop this once you notarize.)
  app "BrokerMenuBar.app"

  # Launch it right after install so it appears in the menu bar in one step. The
  # app then bootstraps the broker daemon as a LaunchAgent (persists across logins).
  postflight do
    system_command "/usr/bin/open", args: ["-a", "#{appdir}/BrokerMenuBar.app"]
  end

  uninstall quit:      "com.bazelbroker.menubar",
            launchctl: "com.bazelbroker.broker"

  zap trash: [
    "~/Library/Application Support/BazelBroker",
    "~/Library/LaunchAgents/com.bazelbroker.broker.plist",
    "~/.config/bazel-broker",
    "~/.local/state/bazel-broker",
  ]
end
