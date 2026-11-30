if (
    $nu.is-interactive
    and ($env.WAYLAND_DISPLAY? | default "" | is-empty)
    and ($env.DISPLAY? | default "" | is-empty)
    and ((^id -u | str trim) != "0")
) {
    if ((^tty | str trim) in ["/dev/tty2" "/dev/tty3"]) {
        exec niri --session
    }
}
