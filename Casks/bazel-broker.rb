# Homebrew cask for the Bazel Broker menu-bar app.
# Install:  brew install --cask papanton/tap/bazel-broker
cask "bazel-broker" do
  version "0.1.0"
  sha256 "424f4cb8b40e73513026a3ada4972851f98ba5cc23990b9e361dad07a5571e81"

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
