# Maven bootstrap

This repository includes a small Windows PowerShell bootstrap script for Apache Maven 3.9.11. It downloads the pinned Maven binary distribution into the user's `.m2/wrapper/dists` cache on first use, then reuses it.

Run from this directory:

```powershell
.\mvnw.cmd -version
.\mvnw.cmd test
```

This is a project-local Maven bootstrap, not the official Maven Wrapper JAR implementation. The official wrapper JAR can be generated later if desired. The bootstrap requires internet access on first run.
