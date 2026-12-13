default:
    @just --list

# Build without activating: catches eval and build errors
build:
    nixos-rebuild build --flake .

# Activate now without adding a boot entry (best for iterating)
test:
    sudo nixos-rebuild test --flake .

# Activate and make it the boot default
switch:
    sudo nixos-rebuild switch --flake .

# Show what changed compared to the running system
diff: build
    nix store diff-closures /run/current-system ./result

# Check the flake evaluates for all hosts
check:
    nix flake check

# Bump all flake inputs
update:
    nix flake update

# Roll back to the previous generation
rollback:
    sudo nixos-rebuild switch --rollback
