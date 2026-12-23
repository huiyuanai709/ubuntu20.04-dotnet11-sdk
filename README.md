# ubuntu20.04-dotnet11-sdk

Minimal Docker image: Ubuntu 20.04 with the .NET 11 SDK.

Ubuntu 20.04 has no .NET 11 apt package, so the SDK is installed with Microsoft's `dotnet-install.sh` from channel `11.0` (latest stable 11.0 SDK). `dotnet` is on `PATH` via `DOTNET_ROOT=/usr/share/dotnet`.

## Build

```bash
docker build -t ubuntu20.04-dotnet11-sdk .
```

## Verify

```bash
docker run --rm ubuntu20.04-dotnet11-sdk dotnet --list-sdks
```
