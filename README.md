find lost nixos config changes
```
find /nix/store -maxdepth 2 -name "flake.nix" -printf '%T@ %p\n' 2>/dev/null | sort -n | tail -n 5
```
