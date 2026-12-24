# OpenBSD porting and build notes

This repository contains experimental compatibility patches
and build instructions, not complete upstream source trees.

## Applying patches

Each patch has an associated commit file identifying the
upstream revision against which it was generated.

Check out that revision before applying the relevant patch.

From the root of the matching upstream repository:

    git apply --check /path/to/component.patch
    git apply /path/to/component.patch

## Iced and libcosmic

Iced is a Git submodule inside libcosmic.

The patches under patches/dependencies/iced must be applied
inside the Iced checkout, not the libcosmic repository root.

The filenames identify the associated libcosmic revision.
The accompanying commit files identify the Iced revision.

The captured changes address Wayland window attributes and
OpenBSD device number types.

## Smithay

The Smithay patch addresses Linux-specific eventfd usage
and EGL dynamic library loading on OpenBSD.

After modifying cached Cargo dependencies, clean the
affected Cargo packages before rebuilding to ensure Cargo
does not reuse older compiled objects.

## Mesa

See mesa/build-instructions.md.

Keep the private Mesa installation separate from OpenBSD's
system libraries.

## COSMIC Panel

From the patched cosmic-panel repository:

    cargo build --locked --offline -p cosmic-panel-bin -j 2

## Clock and launcher button

From the patched cosmic-applets repository:

    cargo build --offline -p cosmic-applet-time -j 2
    cargo build --offline -p cosmic-panel-button -j 2

Install the resulting executables into ~/.local/bin and
their desktop entries into ~/.local/share/applications.

The launcher button additionally requires cosmic-launcher,
pop-launcher and the COSMIC Launcher desktop entry.

## Testing

Start Sway and run scripts/start-panel.sh inside the
graphical session.

## Current limitations

A complete build from a clean OpenBSD installation has not
yet been verified. The patches were developed and tested
incrementally, using the recorded dependency revisions.

The native COSMIC compositor and complete desktop session
remain future work.
