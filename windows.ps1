Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression

scoop install git 7zip
scoop bucket add extras
scoop bucket add nerd-fonts
scoop update

scoop install neovim

[System.Environment]::SetEnvironmentVariable(
    "XDG_CONFIG_HOME",
    "$env:UserProfile\.config",
    [System.EnvironmentVariableTarget]::User)
