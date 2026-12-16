# Inno installer builder

Builds Inno Setup installers (x64 + x86) on a Windows runner for the public GitLab releases listed in manifest.json. Payloads are downloaded from the public GitLab release assets; installers are published as a GitHub release here, then mirrored back to the GitLab releases.
