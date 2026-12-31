# Security

Please report security problems privately through
[GitHub's private reporting](https://github.com/23f3003492/splitcast/security/advisories/new) rather than a
public issue. Fixes go into the latest release only.

Splitcast never connects to the internet, needs no admin rights, and writes only its own settings to
`%APPDATA%\Splitcast`, plus a start-up entry if you turn on opening at sign-in. The optional install script downloads from this repository's releases and checks the
file against its published SHA-256.
