# The macOS apps needed for working at Yielder.
{ ... }:

{
  # Apps from Homebrew (https://formulae.brew.sh/cask/).
  homebrew.casks = [
    "ghostty" # Terminal.
    "docker-desktop" # Containers, used by many projects and devcontainers.
    "google-chrome"
    "microsoft-edge"
    "microsoft-teams"
    "microsoft-azure-storage-explorer" # Browse Azure storage accounts.
    # VS Code is installed outside Homebrew and updates itself; macOS (App
    # Management) blocks Homebrew from adopting it, so it is not listed here.
  ];

  # Office, OneDrive, Windows App and Azure VPN Client are NOT installed here:
  # IT manages them (Intune). Installing them with `mas` would use the Apple ID
  # signed in to the App Store, which on this Mac is a personal account.
}
