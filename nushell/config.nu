$env.LANG = 'en_US.UTF-8'
$env.config = {
  show_banner: false,
  buffer_editor: "nvim",
  abbreviations: {
    v: 'nvim',
    g: 'git',
    gs: 'git status',
    gl: 'git log',
    ga: 'git add .',
    gco: 'git commit -m "',
    gch: 'git checkout',
    l: 'ls -a',
    ll: 'ls -al',
    fg: 'job unfreeze',
    t: 'tmux',
    docker: 'podman',
    dc: 'podman compose',
    lmplan: 'lm --new -e high -t plan "',
    lmimp: 'lm -w "Implement the plan"'
  }
}

alias docker = podman
alias cal = cal --week-start mo

$env.PROMPT_COMMAND = {
    let branch = (git branch --show-current | complete)

    let git_part = if $branch.exit_code == 0 {
        let name = ($branch.stdout | str trim)
        if ($name | is-empty) {
            ""
        } else {
            $" (ansi yellow)($name)(ansi reset)"
        }
    } else {
        ""
    }

    $"(ansi green)(pwd)(ansi reset)($git_part)"
}
$env.PROMPT_INDICATOR = "> "

source $"($nu.cache-dir)/carapace.nu"
