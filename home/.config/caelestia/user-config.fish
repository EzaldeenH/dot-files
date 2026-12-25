# .NET SDK (installed via Microsoft install script)
fish_add_path $HOME/.dotnet $HOME/.dotnet/tools
set -gx DOTNET_ROOT $HOME/.dotnet
alias ef "dotnet ef"
