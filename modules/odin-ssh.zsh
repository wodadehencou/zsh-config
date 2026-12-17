# Password-only SSH login; the password is retrieved from macOS Keychain.
odin() {
  /usr/bin/expect "$HOME/.config/ssh/odin-login.exp" "$@"
}
