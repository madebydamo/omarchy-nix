# Classification of upstream Omarchy migrations for NixOS.
#
# Every file shipped under $out/share/omarchy/migrations/*.sh MUST have a key
# here (enforced by checks.omarchy-migrations). Classes:
#
#   "skip"      — Arch/pacman/limine/snapper-specific, already covered
#                 natively by the NixOS module, or N/A on a NixOS install.
#                 Never executed; the marker is written so the migration is
#                 not retried on every update.
#   "user-safe" — touches only $HOME or `systemctl --user`; executed as-is.
#   "adapter"   — upstream intent kept, mechanics rewritten for NixOS in
#                 pkgs/migrations-nix/<name>.sh (executed INSTEAD of the
#                 vendored script).
#
# When bumping omarchy-src, new vendored migrations fail the check until
# classified here. One revision, one classification commit.
{
  # ---------------------------------------------------------------- adapters
  # nvim remote clipboard repair (349ecc0): replace a known-stale provider
  # with the fixed one from the omarchy-nvim profile path; the pacman -Q /
  # vercmp version gate becomes a check that the packaged provider is not
  # one of the stale versions.
  "1788996284.sh" = "adapter";
  # nvim remote clipboard: provider file lives in the system profile, not
  # /usr/share/omarchy-nvim.
  "1781587663.sh" = "adapter";
  # tmux QoL backfill: keep the ~/.config/tmux edits + gsettings; drop the
  # pacman hardware_packages block (covered natively on NixOS).
  "1784401744.sh" = "adapter";
  # yt-dlp chromium ext: the package part is declarative (module ships
  # yt-dlp); the flags rewrite + native messaging host registration are the
  # user-scope remainder.
  "1780517689.sh" = "adapter";
  # Docker launcher refresh: keep the mutable per-user desktop entry, while
  # leaving docker group membership to users.users.<name>.extraGroups.
  "1787580187.sh" = "adapter";

  # -------------------------------------------------------------- user-safe
  "1780057136.sh" = "user-safe"; # Shift+Enter CSI-u bindings in terminal configs
  "1780294774.sh" = "user-safe"; # shell.json clock format via jq
  "1781043107.sh" = "user-safe"; # theme state ~/.config/omarchy/current -> ~/.local/state
  "1781063758.sh" = "user-safe"; # hyprland.lua bootstrap entrypoint (matches our seed)
  "1781158082.sh" = "user-safe"; # relink nvim theme symlink
  "1784479832.sh" = "user-safe"; # kitty listen_on socket
  "1784508556.sh" = "user-safe"; # chromium flags: pin password-store=gnome-libsecret
  "1784763917.sh" = "user-safe"; # Copy URL native messaging host (writes $HOME only)
  "1784767406.sh" = "user-safe"; # rm obsolete voxtype toggle + hyprctl reload
  "1784989000.sh" = "user-safe"; # shell.json bar layout via jq
  "1785002349.sh" = "user-safe"; # repair nvim theme symlinks
  "1785101000.sh" = "user-safe"; # tailscale-receive user unit (shipped), tailscale-gated
  "1785166747.sh" = "user-safe"; # native messaging hosts for bundled chromium exts
  "1785189600.sh" = "user-safe"; # remove tmux alert hooks + TmuxAlert indicator
  "1785344985.sh" = "user-safe"; # shell.json bar layout via jq: insert omarchy.model-usage widget
  #                           # (idempotent, $HOME-only; HM seeds shell.json once and never
  #                           # refreshes it, so existing users need the in-place edit)
  "1785543725.sh" = "user-safe"; # WhatsApp Slim ext in *-flags.conf ($HOME only)
  "1785608166.sh" = "user-safe"; # omarchy-sleep-lock drop-in in ~/.config/systemd/user + systemctl --user
  "1785633225.sh" = "user-safe"; # foot.ini scrollback multiplier ($HOME only)
  # v4.0.0 wave:
  "1785591762.sh" = "user-safe"; # WhatsApp Slim ext in brave-origin flags ($HOME only)
  "1786098807.sh" = "user-safe"; # relink agent skill symlinks to default/agents/skills/
  #                           # (HM manages the same links; ln -sfn is idempotent and
  #                           # refreshes pre-HM installs)
  "1786099804.sh" = "user-safe"; # rename model-usage bar widget -> agents via jq ($HOME)
  "1786279107.sh" = "user-safe"; # add keyboard-layout widget to bar layout (omarchy-bar put)
  "1786451567.sh" = "user-safe"; # repair theme symlinks (literal ~ targets, $HOME)
  "1786517850.sh" = "user-safe"; # drop retired notification image cache ($HOME)
  "1786549201.sh" = "user-safe"; # install the pick-a-default-agent invitation hook ($HOME)
  "1786643346.sh" = "user-safe"; # Copy URL shortcut re-registration (Chromium profile, $HOME)
  "1786782461.sh" = "user-safe"; # remove literal \n[text-bindings] line in foot.ini ($HOME)
  # v4.0.1/v4.0.2 wave:
  "1787481315.sh" = "user-safe"; # re-stage the current theme to drop installed-theme code
  #                           # (theme staging is $HOME-only; missing theme falls back
  #                           # to omarchy-theme-set "Tokyo Night", also $HOME)
  "1787618700.sh" = "user-safe"; # input-device toggles: generated Lua -> plain name file
  #                           # ($HOME/.local/state) + hyprctl reload
  "1787843905.sh" = "user-safe"; # link omarchy agent skills into ~/.hermes/skills
  #                           # (ln -sfn, idempotent; same model as 1786098807)
  "1788595060.sh" = "user-safe"; # Chromium copy-url + ytdlp native messaging hosts for
  #                           # Brave Origin ($HOME registration; browser not packaged on
  #                           # NixOS, so the hosts simply never load)

  # ------------------------------------------------------------------- skip
  "1778623107.sh" = "skip"; # mpv-mpris via omarchy-pkg-add (pacman)
  "1780739888.sh" = "skip"; # dua-cli/dust package swap (pacman; module concern)
  "1781286586.sh" = "skip"; # satty->tensaku package swap (pacman; module concern)
  "1781485962.sh" = "skip"; # guarded by Arch stock-config SHAs; never matches NixOS seeds
  "1781793381.sh" = "skip"; # udiskie via omarchy-pkg-add (pacman; module concern)
  "1781984677.sh" = "skip"; # snapper repair: /etc/snapper + system units (Arch)
  "1782002156.sh" = "skip"; # retire systemd-networkd (system-level; NixOS is declarative)
  "1782049344.sh" = "skip"; # limine-snapper notifier — never shipped on NixOS
  "1784476564.sh" = "skip"; # mkinitcpio vconsole/LUKS layout (Arch initramfs)
  "1784510887.sh" = "skip"; # Brave Origin beta->stable via AUR helpers
  "1784521870.sh" = "skip"; # update-user-notify .path watcher — not shipped; notifier is native
  "1784568652.sh" = "skip"; # mask NetworkManager-wait-online — native in the module
  #                           # (systemd.services.NetworkManager-wait-online.enable = false)
  "1784672586.sh" = "skip"; # quickshell-git via pacman (we ship nixpkgs quickshell)
  # v4.0.3: 1784809451 (/etc/updatedb.conf + plocate restart) was dropped
  # upstream, superseded by the plocate-updatedb.service.d drop-in (vendored,
  # system unit — services.locate is native here)
  "1784809452.sh" = "skip"; # snapper timeline cleanup (Arch/Btrfs snapper)
  "1784818437.sh" = "skip"; # PAM fingerprint lid gate (NixOS PAM is declarative)
  "1784909971.sh" = "skip"; # mise wrapper regen (mise model rejected — catalog is final)
  "1784914435.sh" = "skip"; # NM wifi powersave — native in the module
  #                           # (networking.networkmanager.wifi.powersave = false)
  "1784917531.sh" = "skip"; # limine initramfs_async=0 kernel cmdline (Arch boot)
  "1784960000.sh" = "skip"; # XPS speaker tuning via omarchy-pkg-add (pacman)
  "1784961000.sh" = "skip"; # zram sysctl apply + dev-zram0.swap restart — native in the
  #                           # module (boot.kernel.sysctl, etc/sysctl.d/99-omarchy-sysctl.conf
  #                           # parity; zramSwap owns the device)
  "1784970000.sh" = "skip"; # logind InhibitDelay drop-in — native in the module
  #                           # (services.logind.settings.Login.InhibitDelayMaxSec = 15)
  "1785013000.sh" = "skip"; # archinstall zram-generator.conf leftover (N/A on NixOS)
  "1785090473.sh" = "skip"; # libfprint-git->libfprint via pacman
  "1785095882.sh" = "skip"; # notify user-units switch; module enables omarchy-migrate-notify natively
  "1785167800.sh" = "skip"; # fcitx5 supervision; module enables omarchy-fcitx5 natively
  "1785273276.sh" = "skip"; # T2 Mac apple-bce->t2bce mkinitcpio/limine-update (Arch boot)
  "1785351479.sh" = "skip"; # pacman -Rns kvantum/kvantum-qt5 (Arch package mutation; the intent —
  #                           # drop kvantum from Qt theming — is applied declaratively in the
  #                           # omarchy-src bump)
  "1785424256.sh" = "skip"; # systemd-oomd enable (native in the module: systemd.oomd.enable
  #                           # + vendored oomd.conf.d / app.slice.d drop-ins via environment.etc)
  "1785511354.sh" = "skip"; # qrencode via omarchy-pkg-add (pacman; module ships qrencode)
  "1785608251.sh" = "skip"; # ddcutil via omarchy-pkg-add (pacman; module ships ddcutil + hardware.i2c)
  "1785617047.sh" = "skip"; # omp via mise wrapper (mise model rejected — catalog is final;
  #                           # oh-my-pi is not in nixpkgs, menu entry hidden)
  "1785637426.sh" = "skip"; # omacalc/gnome-calculator swap via pacman (declarative: module ships
  #                           # omacalc and dropped gnome-calculator)
  "1785846769.sh" = "skip"; # agent mise wrappers (mise model rejected — agents install via the
  #                           # nix catalog: Menu > Install > AI)
  # v4.0.0 wave:
  "1785944594.sh" = "skip"; # T2 Mac suspend/fan defaults: limine + t2fand /etc writes (Arch boot)
  "1786137597.sh" = "skip"; # re-runs 1785944594 (same Arch-boot target)
  "1786181929.sh" = "skip"; # PAM env PATH for SSH commands (/etc/pam.d; NixOS owns PAM)
  "1786273938.sh" = "skip"; # herdr install via omarchy-pkg-add + repo (declarative: module ships
  #                           # pkgs/herdr.nix via appPackages)
  "1786278735.sh" = "skip"; # /etc/ssh/ssh_config.d keepalive (declarative: programs.ssh, below)
  "1786355450.sh" = "skip"; # ttfx swap via omarchy-pkg-add (declarative: appPackages)
  "1786380259.sh" = "skip"; # /etc/bluetooth/main.conf AutoEnable + rfkill machine-wide state
  #                           # (declarative: hardware.bluetooth + systemd-rfkill)
  "1786386460.sh" = "skip"; # libvips via omarchy-pkg-add (declarative: module ships vips)
  "1786391100.sh" = "skip"; # brcmfmac WPA supplicant quirk (Arch install-time fixup)
  "1786447584.sh" = "skip"; # zbar via omarchy-pkg-add (declarative: module ships zbar)
  "1786482992.sh" = "skip"; # Limine kernel-cmdline boot image rebuild (Arch boot)
  "1786539345.sh" = "skip"; # crash-watch setup — the user unit is shipped + enabled natively
  #                           # (modules/nixos default.nix block H); no runtime setup needed
  "1786567036.sh" = "skip"; # unmask wpa_supplicant (iwd-era carryover; NixOS ships NM + supplicant)
  "1786605598.sh" = "skip"; # initramfs rebuild for NVIDIA nouveau firmware (mkinitcpio)
  "1786952219.sh" = "skip"; # mise -> mise-bin repo swap (mise model rejected — catalog is final)
  "1786183928.sh" = "skip"; # regenerate mise tool wrappers (mise model rejected — catalog is final;
  #                           # omarchy-refresh-applications itself stays user-safe)
  # v4.0.1/v4.0.2 wave:
  "1786719479.sh" = "skip"; # Gemini -> Antigravity via omarchy-mise-install (mise model rejected;
  #                           # no NixOS install ever had a gemini mise wrapper or the agent file
  #                           # set to gemini, so every branch is a no-op here)
  "1787133200.sh" = "skip"; # qt6-imageformats via omarchy-pkg-add (declarative: module ships
  #                           # qt6.qtimageformats for webp theme backgrounds)
  "1787215824.sh" = "skip"; # hey via mise wrapper (mise model rejected; hey-cli not in nixpkgs)
  "1787342993.sh" = "skip"; # ori via mise wrapper (mise model rejected; ori not in nixpkgs)
  "1787399318.sh" = "skip"; # quickshell-git -> quickshell via pacman (module ships its own
  #                           # quickshell pin, pkgs/quickshell.nix; upstream's switch-back to
  #                           # the release package is what we already run)
  "1787494718.sh" = "skip"; # FIDO2 authfile ownership in /etc/fido2 (security.pam.u2f owns the
  #                           # authfile declaratively on NixOS)
  "1787515927.sh" = "skip"; # browser policy dir hardening under /etc (module-owned on NixOS)
  "1787573629.sh" = "skip"; # regenerate mise wrappers with --quiet (mise model rejected)
  "1787589206.sh" = "skip"; # pacman SigLevel for the [omarchy] repo (pacman)
  "1787691200.sh" = "skip"; # Chromium first-run EULA seed at /usr/lib/chromium (store path is
  #                           # immutable; nixpkgs chromium answers its own first run)
  "1787760281.sh" = "skip"; # Hermes CLI wrapper via mise (mise model rejected; hermes not in
  #                           # nixpkgs — its menu entries stay behind omarchy-pkg-present guards)
  "1787815267.sh" = "skip"; # CUPS account separation: pacman + systemctl + sysusers (CUPS is
  #                           # services.printing on NixOS)
  "1787865477.sh" = "skip"; # drop the input group grant via gpasswd (users.users is declarative;
  #                           # NixOS never granted input group-wide)
  "1788009111.sh" = "skip"; # remove cups-browsed + implicitclass queues (declarative: the module
  #                           # sets services.printing.browsed.enable = false, same v4.0.2 intent)
  "1788025225.sh" = "skip"; # remove privileged files from retired Omarchy installers
  #                           # (/etc/sudoers.d, /etc/systemd leftovers — never existed on NixOS)
  "1788102906.sh" = "skip"; # Omarchy 3 legacy XCompose include + power udev rules (Omarchy 3
  #                           # artifacts never existed on NixOS installs)
  "1788112314.sh" = "skip"; # rc channel pacman repo pointers (pacman)
  "1788124236.sh" = "skip"; # sshd password-auth hardening via /etc/ssh drop-in (services.openssh
  #                           # is declarative; omarchy-setup-security-sshd is nixos-adapted)
  "1788596255.sh" = "skip"; # vi via omarchy-pkg-add (declarative: module ships nvi as the `vi`
  #                           # command; the pin has no `vi` attr)
  # --- v4.0.3 wave ---
  "1786609204.sh" = "skip"; # qt6-multimedia via omarchy-pkg-add (declarative: module ships
  #                           # qt6.qtmultimedia — native video wallpaper playback)
  "1787215483.sh" = "skip"; # mise settings upgrade.auto_prune (mise model rejected — catalog is
  #                           # final)
  "1788577553.sh" = "skip"; # cursor-agent via mise wrapper (mise model rejected; cursor-agent
  #                           # not on the pin — setup.default.agent.cursor-agent dropped)
  "1788619462.sh" = "skip"; # Hermes theme hand-over (hermes not in nixpkgs; pkg-present
  #                           # self-gates to exit 0, and omarchy-theme-set-hermes is $HOME-only)
  "1788662350.sh" = "skip"; # repair root-owned system-sleep hooks + supergfxd drop-in
  #                           # (/usr/lib/systemd — NixOS owns system units declaratively)
  "1788724825.sh" = "skip"; # Muse Code via mise wrapper (mise model rejected; Meta's muse is
  #                           # NOT the nixpkgs `muse` attr — that is the MusE audio sequencer;
  #                           # setup.default.agent.muse dropped)
  "1788745941.sh" = "user-safe"; # Kitty config repair: stock-sha refresh via
  #                           # omarchy-refresh-config + commenting out unrestricted
  #                           # allow_remote_control ($HOME only)

  # --- post-v4.0.3 wave (31bd80da) ---
  "1789130779.sh" = "user-safe"; # KEF LSX II LT USB sink no-suspend wireplumber conf.d
  #                           # ($HOME copy via omarchy-refresh-config + wireplumber
  #                           # user-unit restart; HM seeds the same file for fresh
  #                           # installs, so only pre-existing homes need this)
  "1788848726.sh" = "skip"; # retire the legacy user icon font (guards on the Arch path
  #                           # /usr/share/fonts/omarchy/omarchy.ttf; NixOS installs never ran
  #                           # the quattro upgrader and the module ships the font declaratively)
  "1788862626.sh" = "skip"; # Elgato Cam Link 4K v4l2 relay setup (Arch hardware fixup: system
  #                           # units, udev trigger, setfacl)

  # --- post-v4.0.3 wave (31bd80da) ---
  "1788941927.sh" = "skip"; # basecamp-cli via mise wrapper (mise model rejected — catalog is
  #                           # final; basecamp is not on the pin and has no menu entry)

  # --- bump b679363 (2026-09-13) ---
  "1789095456.sh" = "skip"; # Panther Lake kernel swap via omarchy-pkg-add + limine
  #                           # rebuild (Arch kernel/boot machinery; the kernel is
  #                           # boot.kernelPackages on NixOS, and pkg-present fails
  #                           # for linux-ptl here, so the script's `|| exit 0`
  #                           # no-ops it anyway)
  "1789310715.sh" = "skip"; # cf (Cloudflare CLI) via omarchy-mise-install (mise model
  #                           # rejected — catalog is final; not a menu entry; the
  #                           # preinstalls-removed guard can legitimately exist via
  #                           # omarchy-remove-preinstalls, so skip is the safe class)

  # --- bump 60663fa (2026-09-19) ---
  "1789294350.sh" = "skip"; # live-apply the BBR + fq sysctls (etc/sysctl.d/
  #                           # 99-omarchy-sysctl.conf) — boot.kernel.sysctl owns
  #                           # them on NixOS; the module gained the two keys in
  #                           # this bump and nixos-rebuild applies them at boot
  #                           # (same doctrine as 1784961000)
  "1789325478.sh" = "skip"; # linux-omarchy default kernel + Limine BOOT_ORDER
  #                           # (Arch kernel/boot machinery; boot.kernelPackages
  #                           # and boot.loader.* are declarative here)
  "1789444024.sh" = "skip"; # DKMS kernel headers repair (pacman; NixOS builds
  #                           # matching kernel headers declaratively)

  # --- bump 349ecc0 (2026-09-27) ---
  # (1789581661, the Elsewhen plugin-link adapter, was renamed upstream to
  # 1790042972 once Elsewhen moved into the shell; its key and adapter are gone.)
  "1788129995.sh" = "user-safe"; # Omasnap replaces Satty/Tensaku: pkg-add/pkg-drop
  #                           # route into the declarative stubs (omasnap ships in
  #                           # appPackages); the imv Ctrl+E rewrite and stale
  #                           # launcher cleanup are $HOME-only
  "1788163635.sh" = "skip"; # revoke legacy passwordless sudo grants in
  #                           # /etc/sudoers.d (never written on NixOS —
  #                           # omarchy-sudo-passwordless is a declarative stub)
  "1789764927.sh" = "adapter"; # OWE video backgrounds + lock feed: keep the
  #                           # theme-set hook and owed.service enable, with the
  #                           # hook sourced from the owe package instead of
  #                           # /usr/share/owe (pkg-add is module-level)
  "1790017600.sh" = "skip"; # retire the mise-built Hermes wrapper (mise model
  #                           # rejected; the wrapper never existed here)
  "1790042972.sh" = "user-safe"; # Elsewhen on the bar: shell rescan (best-effort)
  #                           # + omarchy-bar put — the widget is now built into
  #                           # the vendored shell
  "1790282866.sh" = "user-safe"; # hybrid NVIDIA VA-API fix: sysfs probes +
  #                           # omarchy-state reboot-required ($HOME)
  "1790457067.sh" = "skip"; # loosen the offline mise Node pin (mise model
  #                           # rejected; that config is never seeded here)
  "1790528634.sh" = "user-safe"; # omacom.elsewhen -> omarchy.elsewhen in
  #                           # shell.json + cache clear; its /usr/share link
  #                           # removal never matches here (the HM module drops
  #                           # the old store link) and pkg-drop is a stub
  "1790539857.sh" = "skip"; # Monologue via omarchy-pkg-add (package swap is a
  #                           # module concern: monologue ships in appPackages)

  # --- bump 8b4eae6 (2026-09-30) ---
  "1788279117.sh" = "skip"; # YT6801 ethernet: retire the yt6801-dkms vendor
  #                           # driver for the in-kernel dwmac-motorcomm via
  #                           # pacman + modprobe (kernel modules are
  #                           # boot.kernelPackages on NixOS; yt6801-dkms was
  #                           # never installed here)
  "1790542069.sh" = "skip"; # Hype via omarchy-pkg-add (package swap is a
  #                           # module concern: hype ships in appPackages)

  # --- bump f2a39c4 (2026-10-10) ---
  "1788256455.sh" = "skip"; # repair an Arch polkit PAM stack written by old hardware-auth
  #                           # installers; NixOS generates PAM and never wrote that stack
  "1788261467.sh" = "user-safe"; # seed the Secret portal backend only when no user portal
  #                                # config exists, then restart the per-user portal
  "1788281348.sh" = "user-safe"; # refresh theme intro assets and the session marker ($HOME)
  "1790114905.sh" = "user-safe"; # replace only Omarchy's stale PipeWire host config ($HOME)
  #                                # and try-restart the per-user speaker-tuning service
  "1790397381.sh" = "skip"; # move Arch's OpenClaw seed into a self-updating user runtime;
  #                           # NixOS keeps the catalog-installed CLI instead
  # (1789433473/1790344599/1790608617, the USB/Thunderbolt approval setups, were
  # fully reverted upstream together with the feature.)
  "1790702362.sh" = "skip"; # Arch base-devel/Qt compiler packages; development tools come
  #                           # from the Nix catalog or a consumer development shell
  "1790702606.sh" = "skip"; # omarchy-app's makepkg/PKGBUILD templates need Nix adaptation
  "1790863209.sh" = "skip"; # replace mise's npm Grok wrapper; that wrapper was never
  #                           # installed here and the Nix catalog owns agent packages
  "1791112479.sh" = "skip"; # mise reshim for account dispatch; NixOS supplies its own
  #                           # account wrappers on the session PATH
  "1791123731.sh" = "user-safe"; # append commented transparency examples to looknfeel.lua
  "1791125650.sh" = "skip"; # install privileged fprintd resume hook/service drop-in;
  #                           # fprintd and suspend behavior are declared by the NixOS module
  "1791345484.sh" = "user-safe"; # Disktree package swap routes into the package stubs
  #                                # (appPackages owns it); remove stale $HOME launcher only
  "1791376887.sh" = "user-safe"; # add OverlayScrollbar to the user's existing browser flags
  "1791403252.sh" = "skip"; # reorder /etc/pacman.conf and upgrade Arch packages
  "1791470456.sh" = "user-safe"; # repair bundled background WebP selections ($HOME);
  #                                # the package patch prevents copied store modes leaking
  "1791479273.sh" = "user-safe"; # preserve Voxtype as the configured dictation backend ($HOME)
  "1791542175.sh" = "skip"; # Gliff via omarchy-pkg-add; appPackages owns the package
  "1791581004.sh" = "skip"; # Limine rebuild/boot-menu verification for console kernel param;
  #                           # NixOS builds its kernel command line and boot generations

  # --- bump 33783b1 (2026-10-16) ---
  "1786967403.sh" = "user-safe"; # drop saved workspace layouts of named workspaces ($HOME
  #                              # + hyprctl reload)
  "1787679775.sh" = "skip"; # mise npm lazy-install of the Kimi CLI; the mise model is
  #                           # rejected here and Kimi is not on the nixpkgs pin
  "1789928586.sh" = "skip"; # ARM Limine recovery packages as explicit in the pacman DB
  "1790364978.sh" = "skip"; # GB10 system-sleep disable via an Arch sudo hardware script;
  #                           # sleep masking is consumer NixOS configuration
  "1790517230.sh" = "skip"; # DGX Spark UKI-less boot (efibootmgr + limine tooling)
  "1790917415.sh" = "skip"; # ProArt P14 libinput quirk under /etc/libinput; hardware
  #                           # quirks are consumer udev/libinput configuration here
  "1790917571.sh" = "user-safe"; # ProArt speaker UCM reroute: systemctl --user restarts only
  "1790917620.sh" = "skip"; # N1x pacman.conf repository ordering
  "1790917773.sh" = "skip"; # N1x quiet console via limine-entry-tool
  "1790950659.sh" = "skip"; # N1x Plymouth LUKS panel brightness via mkinitcpio hooks
  "1790953795.sh" = "skip"; # ProArt reserved GPU memory via limine-entry-tool
  "1790973240.sh" = "skip"; # ProArt speaker firmware + LV2 plugins via pkg-add; the
  #                           # firmware is Arch packaging and audio tuning stays
  #                           # user-selectable (omarchy-audio-tuning)
  "1790984400.sh" = "skip"; # Dell XPS 16 reserved GPU memory via limine-entry-tool
  "1790984500.sh" = "skip"; # N1x zram/rtkit/memory tuning via pacman + systemd system
  #                           # units; zram is zramSwap and the sysctls are module-declared
  "1790984600.sh" = "skip"; # N1x USB4 enable via limine-entry-tool kernel params
  "1790984700.sh" = "skip"; # N1x GPU firmware efi_reclaim adjust (limine config sed)
  "1791077437.sh" = "skip"; # N1x move to the linux-omarchy-n1x kernel (pacman/mkinitcpio/
  #                           # limine throughout; kernel choice is boot.kernelPackages)
  "1791134093.sh" = "skip"; # N1x USB4 root-port wakeup udev rule under /etc; udev rules
  #                           # are services.udev.extraRules on NixOS
  "1791147791.sh" = "skip"; # runtime-apply the ARP sysctls; the module ships them via
  #                           # boot.kernel.sysctl and a rebuild/boot applies them
  "1791152480.sh" = "skip"; # N1x rescue UKI removal + pacman hook cleanup
  "1791367434.sh" = "skip"; # shared input-method defaults: pkg-add routes into the
  #                              # declarative stub (the module ships the fcitx5 addons),
  #                              # omarchy-input-method configure is $HOME-only
  "1791403310.sh" = "skip"; # omarchy-hyprland-titlebars via pkg-add; the module ships the
  #                           # plugin (omarchy.appPackages)
  "1791408113.sh" = "skip"; # ProArt fnlock modprobe default + mkinitcpio rebuild;
  #                           # boot.extraModprobeConfig is declarative here
  "1791640449.sh" = "user-safe"; # keyboard-layout widget move via omarchy-bar ($HOME)
  "1791676907.sh" = "user-safe"; # lone-Shift input-method trigger in ~/.config/fcitx5 +
  #                              # busctl --user ReloadConfig
  "1791696584.sh" = "user-safe"; # StartupWMClass repair in ~/.local/share/applications
  "1791698594.sh" = "user-safe"; # workspace-layout lua rewrite ($HOME state)
  "1791705142.sh" = "user-safe"; # window-opaque toggle for animation-off setups ($HOME;
  #                              # the package patch prevents copied store modes leaking)
  "1791708587.sh" = "skip"; # Signed via pkg-add; appPackages owns the package
  "1791722809.sh" = "user-safe"; # herdr tab-bar transparency in ~/.config/herdr/config.toml
  "1791723398.sh" = "adapter"; # nvim transparency snippets: same layout as 1781587663 —
  #                           # the sources live in the omarchy-nvim profile, not
  #                           # /usr/share/omarchy-nvim
  "1791769486.sh" = "skip"; # full revert of the USB/Thunderbolt approval feature:
  #                           # tears down usbguard/bolt state, /etc markers, limine
  #                           # entries and pacman packages that never existed here
  "1791784278.sh" = "skip"; # N1x GPU-memory firmware call + limine entry cleanup
  "1791867831.sh" = "skip"; # N1x CPPC udev rule under /etc (services.udev.extraRules)
  "1791875754.sh" = "user-safe"; # StartupWMClass appends in ~/.local/share/applications
  "1791898365.sh" = "skip"; # limine.conf boot-menu timeout/quiet tuning (/boot)
  "1791934674.sh" = "user-safe"; # omarchy-browser.desktop copy + hyprland-mimeapps.list
  #                              # link routing ($HOME; package patch covers the cp)
  "1791935188.sh" = "adapter"; # browser --no-default-browser-check: keep the $HOME
  #                           # flags.conf appends, drop the root /etc policy writes
  #                           # (browser policy dirs are module-owned)
  "1791968925.sh" = "user-safe"; # shell.json tray reorder via jq ($HOME)
  "1791969355.sh" = "user-safe"; # shell.json bar center split via jq ($HOME)
  "1792020559.sh" = "user-safe"; # fcitx5 candidate-window theming (omarchy theme helpers)
  "1792041364.sh" = "skip"; # Gliff on aarch64 via pkg-add; appPackages owns the package

  # --- bump 3c7027d (2026-10-22) ---
  "1791080527.sh" = "skip"; # Snapdragon camera firmware/udev provisioning; hardware remains consumer-owned
  "1791382872.sh" = "skip"; # mise lazy shims and config rewriting; Nix catalog owns the tools
  "1791621765.sh" = "skip"; # mkinitcpio/Limine boot-image rebuild; NixOS owns its initrd
  "1792202836.sh" = "user-safe"; # user mpv/Chromium flags, gated on Qualcomm hardware
  "1792259038.sh" = "user-safe"; # remembered background paths under HOME; store copies are made writable
  "1792334754.sh" = "skip"; # OpenClaw self-updating runtime; the Nix CLI remains catalog-owned
  "1792343099.sh" = "skip"; # removes user's Node request in favor of mise defaults not installed here
  "1792343225.sh" = "skip"; # moves mise pruning settings to an Arch-owned system file
  "1792345511.sh" = "skip"; # T3 package-to-AppImage conversion; retain the Nix catalog package
  "1792359308.sh" = "skip"; # Snapdragon camera package setup; hardware remains consumer-owned
  "1792474908.sh" = "user-safe"; # repair Brave Origin shortcut in user profiles; reuses 1786643346
  "1792507034.sh" = "skip"; # root NetworkManager reload; native connectivity config activates at rebuild
  "1792648436.sh" = "user-safe"; # migrate DND and retire the old notification state under HOME

  # --- 2026-10..2026-12 quattro sync wave ---
  "1787481314.sh" = "skip"; # Install Osaka Jade from its own repo for anyone still on it
  "1787689809.sh" = "skip"; # Restore wired Xbox controller support alongside xpadneo
  "1789747667.sh" = "skip"; # Install rtkit so PipeWire gets realtime priority
  "1791554699.sh" = "skip"; # Switch to Omarchy's power-profiles-daemon build with CPPC support for AR
  "1792274968.sh" = "skip"; # Install PipeWire's JACK and GStreamer plugins on ARM
  "1792504295.sh" = "skip"; # Build the lazy shims for the newly declared default coding agents
  "1792634594.sh" = "skip"; # Clear SoundWire routes the retired N1x UCM profiles left in the saved mi
  "1792902457.sh" = "skip"; # Theme Qt apps through qtengine instead of the GTK platform theme
  "1792965062.sh" = "skip"; # Name the hibernation resume device by its filesystem UUID
  "1792977340.sh" = "skip"; # Give the ASUS ProArt P16 (NVIDIA N1x) speakers ASUS's amplifier tuning
  "1793069744.sh" = "skip"; # Recheck FIDO2 authfile paths previously marked repaired
  "1793108054.sh" = "skip"; # Install the native Omarchy screensaver
  "1793143637.sh" = "skip"; # Leave the ASUS ProArt P16 the ProArt P14's room for docks behind its USB
  "1793179949.sh" = "skip"; # Keep your own touchpad gestures instead of Omarchy's new defaults
  "1793301931.sh" = "skip"; # Give the ASUS Zenbook A16 (UX3607OA) working speakers, microphones and A
  "1793315076.sh" = "skip"; # Load Omarchy's shell setup on Apple Silicon
  "1793364921.sh" = "skip"; # Give the ASUS Zenbook A16 (UX3607OA) its DSP firmware, Wi-Fi board data,
  "1793452544.sh" = "skip"; # Install Intel hardware video decoding on GPUs named only \"[Intel Graphi
  "1793461630.sh" = "user-safe"; # Move each monitor's workspace blocks and scaling log into ~/.local/state
  "1793464570.sh" = "skip"; # Mark the T2 Mac t2bce_vhci initramfs module optional so other kernels bu
  "1793467369.sh" = "skip"; # Move monitors.lua's defaults and saved monitor scales over to the monito
  "1793477875.sh" = "skip"; # Move dictation to Alt + Space, keeping F9 and Super + Ctrl + X for exist
  "1793531426.sh" = "skip"; # Keep GB10 CPU cores out of deep idle states whose wakeup latency the fir
  "1793545066.sh" = "skip"; # Make the ASUS Zenbook A16 keyboard's top row send media keys by default
  "1793563475.sh" = "skip"; # Install omarchy-local-ai so the agents panel can offer local models that
  "1793565796.sh" = "user-safe"; # Open OpenCode 2 with the Omarchy theme
  "1793620666.sh" = "skip"; # Show the disk unlock prompt on the ASUS Vivobook S 15 (S5507QA, Snapdrag
  "1793650506.sh" = "skip"; # Install the OEM firmware package on Snapdragon machines that have one
  "1793663784.sh" = "skip"; # Embed the machine's own device tree in a Snapdragon boot image
  "1793667581.sh" = "skip"; # Finish Superwhisper setup for installs that came up with it unconfigured
  "1793685083.sh" = "skip"; # Switch NVIDIA machines on linux-omarchy from DKMS to prebuilt NVIDIA mod
  "1793809102.sh" = "skip"; # Give a Qualcomm Wi-Fi card that linux-firmware does not list its card fa
  "1793836476.sh" = "skip"; # Bring up the HP ZBook Ultra G3a speakers and microphones with its own UC
  "1793854933.sh" = "skip"; # Show the disk unlock prompt on Snapdragon X2 machines by loading their U
  "1793989240.sh" = "skip"; # Keep the Snapdragon device tree list current when a kernel update brings
  "1794017822.sh" = "skip"; # Give the ASUS ProArt PZ13 (HT5306QA) working speakers and microphones
  "1794044481.sh" = "skip"; # Bring up the Anduril BlueChip's speakers and microphones with its own UC
  "1794060269.sh" = "skip"; # Quiet the efivarfs mount error Snapdragon laptops print at boot
  "1794065688.sh" = "skip"; # Stop the watchdog timeout error Snapdragon laptops print at shutdown
  "1794068501.sh" = "skip"; # Give the Herdr desktop app the same keybindings as the terminal herdr
  "1794088337.sh" = "skip"; # Turn off suspend on the ASUS Zenbook A16 (UX3607OA) until it sleeps reli
  "1794165002.sh" = "skip"; # Replace Evince with Papers as the document viewer
  "1794210626.sh" = "skip"; # Install Omarchy's browser extensions in Google Chrome, which ignores --l
  "1794228778.sh" = "skip"; # Boot the LCD Surface Pro 11 (Snapdragon X Plus) on its own device tree
  "1794330979.sh" = "skip"; # Replace Nautilus with Files as the file manager
  "1794341736.sh" = "skip"; # Keep Neovim as the editor on existing installs now that new ones start w
  "1794344676.sh" = "skip"; # Share the global AGENTS.md with added Grok accounts
  "1794351944.sh" = "skip"; # Install xdg-user-dirs, which left with Nautilus
  "1794380120.sh" = "skip"; # Set up the Surface Laptop 8 on installs made before its board setup
  "1794387387.sh" = "skip"; # Keep the legacy Super + Ctrl + X dictation toggle ahead of the new agent
  "1794390043.sh" = "skip"; # Open text files in the default editor from every app
  "1794391847.sh" = "skip"; # Seed the 1Password extension for Google Chrome where Chromium has it
  "1794393156.sh" = "skip"; # Bring back Papers and xdg-user-dirs, removed along with Nautilus
  "1794396478.sh" = "skip"; # Install CMake for building Omarchy-style apps
  "1794397144.sh" = "skip"; # Drop the Yaru icon theme, now that Files draws its own icons
  "1794401477.sh" = "skip"; # Bring back Ghostscript, removed along with Nautilus
  "1794416700.sh" = "skip"; # Show the disk unlock prompt on the HP OmniBook X 14 (14-fe0, Snapdragon
  "1794417300.sh" = "skip"; # Give the Wi-Fi card of the HP OmniBook X 14 (WCN6855) its card family's
  "1794432305.sh" = "skip"; # Give the Acer Aspire 16 AI (A16-11M) working speakers and microphones
  "1794472964.sh" = "skip"; # Keep Papers and xdg-user-dirs through orphan cleanup
  "1794481999.sh" = "skip"; # Show the disk unlock prompt on the Lenovo IdeaCentre Mini 01Q8X10 (Snapd
  "1794484010.sh" = "user-safe"; # Draw Omarchy's own app icons in the current theme's colors
  "1794495065.sh" = "skip"; # Add Terminal and Browser to the app launcher
  "1794503281.sh" = "skip"; # Give Snapdragon power profiles a CPU frequency floor for bursty work
  "1794518371.sh" = "skip"; # Install xrandr so Wine tray menus open at the pointer
  "1794526429.sh" = "skip"; # Show the disk unlock prompt on the Acer Aspire 16 AI (A16-11M, Snapdrago
  "1794593943.sh" = "skip"; # Let the DSPs start on Snapdragon machines whose root disk is on a USB-A
  "1794594909.sh" = "skip"; # Copy the USB4 router firmware for the Surface Laptop 8's second USB-C po
  "1794609353.sh" = "skip"; # Keep the Lenovo Yoga Slim 7x from waking itself in deep suspend with the
  "1794642577.sh" = "skip"; # Open Slack with its own launcher again, now that Slack theme sync is gon
  "1794644424.sh" = "user-safe"; # Draw the default apps' icons as an icon set in the current theme's color
  "1794673542.sh" = "skip"; # Drop the N1x rescue boot entry
  "1794674229.sh" = "skip"; # Leave Turing's NVIDIA firmware out of the N1x initramfs
  "1794675791.sh" = "skip"; # Give the HP OmniBook 3 working speakers and microphones
  "1794695964.sh" = "skip"; # Show the disk unlock prompt on the ASUS Vivobook S 16 (S3607QA, Snapdrag
  "1794718518.sh" = "skip"; # Set up the Surface Laptop 7 15\" on installs made before its board setup
  "1794734797.sh" = "skip"; # Start the Snapdragon CPU floor at boot, out of its ordering cycle with p
  "1794741886.sh" = "skip"; # Point Google Chrome at the bundled extensions' current ids
  "1794746572.sh" = "skip"; # Install the OEM firmware packages added since the first run
  "1794763180.sh" = "skip"; # Add launchers for the coding agents already signed in
  "1794765111.sh" = "skip"; # Show the disk unlock prompt on the ASUS Zenbook A14 (UX3407QA and UX3407
  "1794767451.sh" = "skip"; # Boot the LCD IdeaPad Slim 5x on its own device tree
  "1794774234.sh" = "skip"; # Replace imv and mpv with Omaview
  "1794775358.sh" = "skip"; # Use Files for other apps' Open and Save dialogs
  "1794778430.sh" = "skip"; # Keep the Samsung Galaxy Book4 Edge 14 from sleeping the AOSS
  "1794784953.sh" = "skip"; # Show the disk unlock prompt on the Lenovo IdeaPad Slim 5x
  "1794839007.sh" = "skip"; # Add launchers for the local models already set up
  "1794844505.sh" = "skip"; # Build Snapdragon boot images with a stub that holds every device tree
  "1794855305.sh" = "skip"; # Let AMD GPUs map all of RAM but 8 GiB, not half
  "1794859637.sh" = "skip"; # Take the T2 Mac packages from the Omarchy repository
  "1794864665.sh" = "skip"; # Install the Surface Laptop 7 15\"'s support package on installs made bef
  "1794909082.sh" = "skip"; # Show the Samsung Galaxy Book4 Edge 14's disk unlock prompt and add its k
  "1794929085.sh" = "skip"; # Wake from sleep without an 80 second freeze on the HP ZBook Ultra G3a 16
  "1794931275.sh" = "skip"; # Add launchers for the agent harnesses already installed
  "1794938310.sh" = "skip"; # Turn off herdr's own update check, since pacman updates herdr
  "1794988405.sh" = "user-safe"; # Link every agent skill from the Omarchy tree in use
  "1795004054.sh" = "skip"; # Use theme intros from the external package
  "1795011237.sh" = "skip"; # Return freed GPU memory to the system at once on GB10 machines
  "1795023056.sh" = "skip"; # Install Fantasi, the image maker
  "1795080474.sh" = "skip"; # Add Game Vibes, Omarchy's games, to the app launcher
  "1795081497.sh" = "skip"; # Keep the kernel's default free-memory watermark on GB10 machines
  "1795081508.sh" = "skip"; # Remove the retired Direct Boot EFI entry so the machine boots through Li
  "1795093470.sh" = "skip"; # Use theme loops from the external package
  "1795093910.sh" = "user-safe"; # Relink agent skills for the omarchy-make-* and omarchy-contribute skills
  "1795099916.sh" = "skip"; # Put the camera and video settings back into the browser flags of Snapdra
  "1795113315.sh" = "skip"; # Restage the current theme so it picks up its packaged background loops
  "1795181196.sh" = "user-safe"; # Relink agent skills for the omarchy-diagnose-crash rename
  "1795191169.sh" = "skip"; # Install Flowtunes, endless music in the genre you pick
  "1795200237.sh" = "skip"; # Put the local models icon beside the agents icon
  "1795263097.sh" = "skip"; # Count this install as updated, so the bar keeps watching only Omarchy
  "1795274792.sh" = "skip"; # Show the disk unlock prompt on Snapdragon X laptops
  "1795277141.sh" = "skip"; # Remove the launchers of local image, video and music models
  "1795284903.sh" = "skip"; # Install the FaceTime HD camera driver on Intel Macs that have one
  "1795285870.sh" = "skip"; # Stop horizontal-line display glitches on the HP ZBook Ultra G3a 16
  "1795294173.sh" = "skip"; # Link Omarchy's Pi extensions (web_fetch, todo_write, subagents) and cond
  "1795318856.sh" = "skip"; # Install Pi as a package instead of a mise tool
  "1795337583.sh" = "skip"; # Install the Surface Laptop 7 13.8\"'s Wi-Fi and Bluetooth addresses, ipt
  "1795348551.sh" = "skip"; # Keep Panel Replay on for the HP ZBook Ultra G3a 16 display fix
  "1795354093.sh" = "skip"; # Let Intel GPUs map all of RAM but 8 GiB, not half
  "1795354646.sh" = "skip"; # Install Podman and crun, which run local models, on machines installed b
  "1795354955.sh" = "skip"; # Install kmscon, which setup after a factory reset is drawn in
  "1795372675.sh" = "skip"; # Leave the loaded-resource listing out of Pi's startup, under the Omarchy
  "1795376239.sh" = "skip"; # Start Pi straight at the editor, without its header
  "1795380483.sh" = "skip"; # Remove the local models icon from the bar
  "1795430592.sh" = "skip"; # Stop the Lenovo Yoga Slim 7x DSPs and Wi-Fi around hibernation, so it re
  "1795441383.sh" = "skip"; # Install coding agents and CLI tools as packages instead of mise tools
  "1795441583.sh" = "skip"; # Pre-generate shutdown-ramfs after boot for faster shutdown
  "1795450903.sh" = "skip"; # Unload MediaTek MT7925 Bluetooth cleanly on shutdown or reboot
  "1795507470.sh" = "skip"; # Leave Firefox and Zen updates to pacman instead of their own updater
  "1795509904.sh" = "skip"; # Cap zram at 8 GiB with lzo-rle and prefer dropping page cache over swapp
  "1795538865.sh" = "skip"; # Protect desktop session slice from swap-out and CPU starvation
  "1795551325.sh" = "skip"; # Re-enable the HP ZBook Ultra G3a's internal Bluetooth USB port
  "1795570820.sh" = "skip"; # Stop the DSPs and Wi-Fi around hibernation on every Snapdragon X1 laptop
  "1795600968.sh" = "skip"; # Isolate local AI models in their own low-priority slice
  "1795602376.sh" = "skip"; # Offer to switch the default browser from Chromium to Google Chrome
  "1795604021.sh" = "skip"; # Install dell-xps-touchpad-haptics on Dell XPS systems with the N1x Synap
  "1795613633.sh" = "skip"; # Enable speaker tuning for the Dell XPS 16 (DX16263, N1x)
  "1795618765.sh" = "skip"; # Point git's GitHub credentials at the packaged gh
  "1795692084.sh" = "skip"; # Install the ASUS Zenbook A16 (UX3607OA) camera support package
  "1795692660.sh" = "skip"; # Update the bar clock as soon as the time or timezone changes
  "1795697268.sh" = "skip"; # Enable speaker tuning for the Flower Sakura (FRANQE0006)
  "1795698357.sh" = "skip"; # Install the Anduril BlueChip camera support package
  "1795704234.sh" = "skip"; # Update speaker tuning for the ASUS Zenbook A16 (UX3607OA)
  "1795705800.sh" = "skip"; # Move Anduril BlueChip camera relay and tunings to userland (omarchy-came
  "1795709363.sh" = "skip"; # Add Shure MV7+ microphone panel and hidraw udev rule
  "1795719018.sh" = "skip"; # Stop suspending a docked laptop on external power when its display blink
  "1795725833.sh" = "skip"; # Enable Panel Self Refresh on the ASUS Zenbook A16 (UX3607OA)
  "1795743653.sh" = "skip"; # Point git's retired gh shim credentials at the packaged gh
  "1795756159.sh" = "skip"; # Enable Intel HWP dynamic boost for snappier I/O wakeups
  "1795770783.sh" = "skip"; # Keep balanced power profile on balance_performance when on battery
  "1795772620.sh" = "skip"; # Install and enable intel-lpmd on Arrow Lake-U and Wildcat Lake Intel lap
  "1795775300.sh" = "skip"; # Disable NMI watchdog to save power
  "1795775400.sh" = "skip"; # Enable intel-lpmd dynamic WLT optimization on Meteor Lake laptops
  "1795777042.sh" = "skip"; # Remove the Image Viewer launcher, now that Omaview has replaced imv
  "1795778751.sh" = "skip"; # Enable hardware video decoding and encoding in Chromium-based browsers
  "1795784791.sh" = "skip"; # Set transparent huge pages to madvise and cap systemd journal size
  "1795784805.sh" = "skip"; # Re-enable deep sleep (s2idle) on the ASUS Zenbook A16 (UX3607OA)
  "1795785360.sh" = "skip"; # Ensure udisks2 is explicitly installed for omarchy-drive-automount
  "1795788500.sh" = "skip"; # Tune zram and reclaim for 8 GiB machines
  "1795788560.sh" = "skip"; # Enable browser Memory Saver on 8 GiB machines
  "1795788620.sh" = "skip"; # Socket-activate CUPS so cupsd starts on demand
  "1795789868.sh" = "skip"; # Enable Panel Self Refresh on the Anduril BlueChip
  "1795790700.sh" = "skip"; # Protect desktop session file cache and tighten OOM pressure response
  "1795791370.sh" = "skip"; # Put mise shims ahead of system binaries for SSH commands, as in a deskto
  "1795791705.sh" = "skip"; # Enable power tuning and PSCI deep sleep on the ASUS Zenbook 14 (UX3480QA
  "1795792977.sh" = "skip"; # Install OpenRazer on Razer laptops so the keyboard lighting follows the
  "1795797352.sh" = "skip"; # Remove the .NET 9 runtime Omarchy installed for Pinta
  "1795799308.sh" = "skip"; # Unlock encrypted drives with the keyfiles udiskie was configured to use
  "1795805414.sh" = "skip"; # Drop obsolete Dell XPS 13 DX13260 audio workarounds
  "1795809357.sh" = "skip"; # Enable Panel Self Refresh on the Microsoft Surface Pro 11 OLED
  "1795818722.sh" = "skip"; # Switch machines on linux-omarchy from v4l2loopback-dkms to prebuilt linu
  "1795834060.sh" = "skip"; # Replace Plymouth with the Omarchy boot splash, and SDDM with greetd's lo
  "1795856518.sh" = "skip"; # Keep external USB3 controllers active on the ASUS Zenbook 14 (UX3480QA)
  "1795860829.sh" = "skip"; # Enable speaker tuning for the ASUS Zenbook 14 (UX3480QA)
  "1795870000.sh" = "skip"; # Match Tokyo Night's boot splash and login screen colors to Plymouth's
  "1795870526.sh" = "skip"; # Switch Chromium browsers that never chose a frame to the system title ba
  "1795872650.sh" = "skip"; # Autoload the ntsync kernel module for Proton and Wine gaming performance
  "1795943076.sh" = "skip"; # Ensure installed pacman signing keyrings are trusted
  "1795943077.sh" = "skip"; # Install the Tiny background and boot entry
  "1795944847.sh" = "skip"; # Tune kernel VM, split-lock, THP, and network defaults for desktop respon
  "1795944906.sh" = "skip"; # Cap NVMe APST wake latency
  "1795945139.sh" = "skip"; # Switch Btrfs fstab mounts to noatime and compress=zstd:1
  "1795954705.sh" = "skip"; # Restore kernel default proactive memory compaction
  "1795961905.sh" = "skip"; # Name the HEY and Zoom windows in their launchers, so titlebars show thei
  "1795963011.sh" = "skip"; # Show an agent's logo on its own in the titlebar of its terminal
  "1795964473.sh" = "skip"; # Start Chromium browsers that have no profile yet on the system title bar
  "1795967957.sh" = "skip"; # Hide the close button GTK apps and Firefox draw in their own header bar
  "1795972629.sh" = "skip"; # Generate themed shutdown icon for the current theme
  "1795986613.sh" = "skip"; # Put the MacBookPro16,1's panel on the Intel GPU at boot to avoid a hang
  "1796052061.sh" = "skip"; # Enable nvidia-powerd Dynamic Boost on supported NVIDIA laptops
  "1796055708.sh" = "skip"; # Restore the last session in Chromium-family browsers by default
  "1796064502.sh" = "skip"; # Remove agent launchers left for agents that are not installed
  "1796067194.sh" = "skip"; # Remove cpuidle.governor=teo from boot entries
  "1796068910.sh" = "skip"; # Move the dock to the right when the bar is at the bottom
  "1796068911.sh" = "skip"; # Hide the dock until the pointer reaches its edge, unless workspaces floa
  "1796092766.sh" = "skip"; # Enable the ASUS Zenbook A14 (UX3407NA) front camera relay and tuning
  "1796121281.sh" = "skip"; # Show the terminal prompt and cursor in Foot's titlebar
  "1796123140.sh" = "skip"; # Show an unframed pulse icon in Activity Monitor's titlebar
  "1796124612.sh" = "skip"; # Draw icon-set icons for local models and desktop AI apps
  "1796126326.sh" = "user-safe"; # Redrawing app icons for newly added default and optional app icons
  "1796127612.sh" = "skip"; # Move the agent account dispatchers to ~/.local/state/omarchy
  "1796128215.sh" = "skip"; # Enable alternate-screen rendering by default for Antigravity CLI
  "1796159873.sh" = "skip"; # Enable Apple Silicon GPU support in btop
  "1796163594.sh" = "skip"; # Play the Omarchy welcome tune the first time cliamp opens
  "1796165559.sh" = "skip"; # Switch NVIDIA 580xx machines on linux-omarchy from DKMS to prebuilt modu
  "1796190364.sh" = "skip"; # Enable Bluetooth device privacy so Xbox controllers keep their pairing
  "1796196139.sh" = "skip"; # Install the generation-correct Intel VAAPI driver
  "1796201588.sh" = "skip"; # Configure s2idle sleep on the HP OmniBook X 14-kr1xxx
  "1796207640.sh" = "skip"; # Give a console keymap the XKB layout the boot splash types the disk pass
  "1796213685.sh" = "user-safe"; # Redraw the Cursor editor's icon as Grok Build's mark
  "1796217165.sh" = "skip"; # Tune T2 Mac fan curve to stay quiet under bursty loads
  "1796221423.sh" = "skip"; # Give the HP OmniBook Ultra 14 working speakers and microphones
  "1796229600.sh" = "skip"; # Select the V4L2 hardware video decoder in Chromium on Snapdragon laptops
  "1796232342.sh" = "skip"; # Switch single-kernel linux-omarchy systems to the prebuilt Intel IPU7 mo
  "1796247972.sh" = "skip"; # Switch multi-kernel linux-omarchy NVIDIA systems from DKMS to prebuilt m
  "1796257650.sh" = "skip"; # Enable s2idle deep sleep and USB power management on the HP OmniBook Ult
  "1796274360.sh" = "skip"; # Include Adreno X2 AQE microcode in the Snapdragon X2 initramfs
  "1796287624.sh" = "skip"; # Switch Xbox controller support on linux-omarchy from xpadneo-dkms to the
  "1796291500.sh" = "skip"; # Swap stock Mesa and vulkan-asahi to mesa-aurora and vulkan-aurora for li
  "1796291601.sh" = "skip"; # Move legacy Apple Silicon screen-share picker and voxtype builds to pack
  "1796292212.sh" = "skip"; # Install and enable intel-lpmd on Arrow Lake-H Intel laptops
  "1796295003.sh" = "skip"; # Grant active desktop user access to Qualcomm Hexagon NPU
  "1796296710.sh" = "skip"; # Install omarchy-boot-secure for opt-in UEFI Secure Boot
  "1796300946.sh" = "skip"; # Make Bluetooth Xbox controllers work out of the box on linux-omarchy
  "1796310905.sh" = "skip"; # Switch Wi-Fi power save to battery-only management for verified radios
  "1796318271.sh" = "skip"; # Install the Tiny status bar
  "1796321125.sh" = "skip"; # Install the Tiny launcher
  "1796346000.sh" = "skip"; # Disable Limine snapshot sync when Limine is not the active boot loader
  "1796347250.sh" = "skip"; # Enable sleep and USB/PCIe wakeup tuning on the HP OmniBook 5 Laptop 14-h
  "1796371830.sh" = "user-safe"; # Update the sleep-lock service lifetime on upgraded installs
  "1796372352.sh" = "skip"; # Grant local seat access to DRM accelerator devices (Intel NPU)
  "1796372353.sh" = "skip"; # Install intel-lpmd wake-boost sleep hook on laptops with LP-E core confi
  "1796379325.sh" = "skip"; # Install ROCm's GPU tools for AMD GPUs, so btop shows the GPU
  "1796442414.sh" = "skip"; # Install omarchy-boot-secure for opt-in UEFI Secure Boot on aarch64
  "1796457399.sh" = "skip"; # Move Files (Folio) pinned folders to Folio's own bookmarks file
  "1796559010.sh" = "skip"; # Take the GPU memory raise back from machines with a discrete AMD GPU
  "1796567651.sh" = "skip"; # Show the disk unlock prompt on the HP OmniBook 3 16-ct0 (Snapdragon C1)
  "1796567652.sh" = "skip"; # Give the HP OmniBook 3 16-ct0 (Snapdragon C1) working speakers, headset
  "1796583325.sh" = "skip"; # Boot the LCD ASUS Vivobook S 14 S3407QA on its own device tree
  "1796591343.sh" = "skip"; # Hold the ASUS Zenbook A16 (UX3607OA) NVMe link at PCIe Gen3 so the disk
  "1796615272.sh" = "skip"; # Repair console-only keymaps for the native boot splash
  "1796627673.sh" = "skip"; # Use a linear 55-80 °C T2 Mac fan curve to prevent thermal throttling
  "1796630073.sh" = "skip"; # Install ssh-tpm-agent and make it the SSH agent on computers with a TPM
  "1796658668.sh" = "skip"; # Enable speaker tuning for the Lenovo Yoga Slim 7x 14Q8X9 (83ED)
  "1796739295.sh" = "user-safe"; # Replace the theme's hex gum colors in the session environment with palet
  "1796852927.sh" = "skip"; # Guard the MediaTek MT7925 Bluetooth shutdown hook
  "1796858936.sh" = "skip"; # Enable the Microsoft Surface Laptop 8 front camera relay and tuning
  "1796950673.sh" = "skip"; # Hold CX at minimum operating level during sleep on the ASUS Zenbook 14 (
  "1797103172.sh" = "skip"; # Hard-protect the desktop session's memory and kill apps on pressure alon
  "1797109732.sh" = "skip"; # Keep the hibernation swapfile for hibernating only
  "1797182527.sh" = "skip"; # Put ~/.local/bin ahead of system binaries for SSH commands, as in a shel
  "1797201613.sh" = "user-safe"; # Link the new omarchy-computer agent skill
  "1797208454.sh" = "user-safe"; # Link the new omarchy-phone agent skill
  "1797234598.sh" = "skip"; # Remove obsolete intel-lpmd wake-boost sleep hook on Lunar Lake laptops
  "1797244131.sh" = "skip"; # Remove obsolete intel-lpmd wake-boost sleep hook on Arrow Lake-H, Panthe
  "1797245132.sh" = "skip"; # Scale the desktop's memory floors to RAM on machines under 9 GiB
  "1797249403.sh" = "skip"; # Disable Superwhisper keepMicrophoneReady on laptops to allow audio DSP s
  "1797258304.sh" = "skip"; # Unload Broadcom Wi-Fi before hibernating on MacBookPro12,1
  "1797258432.sh" = "user-safe"; # Link the new omarchy-browser agent skill
  "1797278469.sh" = "skip"; # Tune zram and reclaim for 12 and 16 GiB machines
  "1797323333.sh" = "skip"; # Scale zram, swappiness, and kswapd watermarks proportionally to RAM
  "1797521694.sh" = "skip"; # Set the Wi-Fi regulatory country from the current time zone
  "1797578202.sh" = "skip"; # Disable spurious PCIe Wi-Fi and ADSP GLINK sleep wakeups on the ASUS Zen
  "1797591414.sh" = "skip"; # Disable spurious PCIe Wi-Fi and ADSP GLINK sleep wakeups on Qualcomm Sna
  "1797591819.sh" = "skip"; # Remove Pinta and its .NET runtime
  "1797807424.sh" = "skip"; # Enable Panel Self Refresh on the ASUS Zenbook A14 (UX3407NA)
  "1797949266.sh" = "skip"; # Enable Panel Self Refresh on the Lenovo Yoga Slim 7 14Q8Y11 (X2 Plus)
  "1797949267.sh" = "skip"; # Enable s2idle deep sleep and USB power management on the Lenovo Yoga Sli
  "1797950753.sh" = "skip"; # Give the Lenovo Yoga Slim 7 14Q8Y11 and Slim 7x Gen 11 working speakers
}
