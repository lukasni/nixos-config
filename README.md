# NixOS configuration

This is my personal nixos configuration slowly coming together as I attempt 
to wrap my head around the many concepts.

This has been built partially with the assistance of GitHub Copilot, handle
with care.

`flake.nix` is the entry point, defining inputs and tying together outputs

The outputs are built using `flake-parts` (through the mkFlake function).

`import-tree` dynamically discovers the modules in the modules directory.

## How it fits together

The configuration attempts to follow the [Dendritic pattern](https://github.com/mightyiam/dendritic).
`flake.nix` uses `import-tree` to load Nix files under `modules/` as
top-level flake-parts modules. Those files contribute smaller NixOS or Home
Manager modules to named profiles. Nix merges contributions with the same
profile name; loading a file does not automatically select its profile for
every host.

The existing host in `modules/hosts/p43s.nix` combines:

- `nixos.base`: shared system tools and Nix settings.
- `nixos.workstation`: graphical desktop and workstation services.
- `nixos.lukas`: Lukas's account, shell and regional settings.
- `homeManager.lukas` and `homeManager.workstation`: personal and graphical
  user settings, managed by Home Manager inside NixOS.
- `hosts/p43s/hardware-configuration.nix`: the laptop's generated hardware,
  disk and swap settings, imported explicitly rather than by `import-tree`.

Feature files can contribute to more than one profile: for example,
`modules/tools/ssh.nix` contains both system and user settings. Keep
GNOME-specific settings in the workstation profiles, rather than the shared
base. Put new top-level feature modules under `modules/`; paths under that
directory are automatically imported, except paths excluded by `import-tree`.

## Adding a machine

Generate and review a hardware configuration on the new machine, keep it in
its own directory under `hosts/`, and explicitly import it from a new host
module under `modules/hosts/`. Do not reuse the P43s disk UUIDs or swap
settings. Choose the appropriate existing profiles, and set the new host's
name, platform, boot settings and initial `system.stateVersion`. The
`portability` check evaluates a minimal second configuration without the
laptop's disks, Lukas's account or GNOME.

`system.stateVersion` and `home.stateVersion` preserve compatibility with the
installation's original defaults. Do not update them merely because NixOS or
Home Manager was upgraded; consult the relevant release notes first.

## Check and apply changes

Use `nh` to check & apply changes

```sh
nh os switch --dry
```

```sh
nh os switch
```