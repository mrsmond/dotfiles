# dotfiles
I followed [this guide](https://www.atlassian.com/git/tutorials/dotfiles) to
create a bare git repo on the side to manage my configuration files.

First I created a repo on github, then cloned it to my machine using the instruction below for setting it up on a new machine.

The directory name `.dotfiles` is in the `.gitignore` file.

Remember to use the config alias to add files, commit them, etc.

Remember to add your public ssh key to [github](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).

## Starting on a new machine
Get the bare repo into the `.dotfiles` directory:

```
git clone --bare  git@github.com:mrsmond/dotfiles.git $HOME/.dotfiles
```

Create the alias given in the guide (for bash and zsh). Note that this is already set in .bash_aliases which will be checked out, but saves a bit of typing now.
```
alias config='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
```

Make sure the username is the same as the repo so I don't use my work details:

```
config config user.name "mrsmond"
config config user.email "my email"
```

Check out all the managed files:
```
config checkout
```

To only track files I've added, which is part of the trick of this method:

```
config config --local status.showUntrackedFiles no
```

Create a branch to work off:

```
config checkout -b <branch name>
```

The main branch is for my work WSL set up.

## Windows
On Windows, via PowerShell, if you get the following error:

> git@github.com: Permission denied (publickey).

There can be several things wrong, e.g. see [help](https://docs.github.com/en/authentication/troubleshooting-ssh/error-permission-denied-publickey). For me, I created a key with a non-standard name, which you can test with:

```
ssh -i ~/path/to/key/file -vT git@github.com
```

I had to make sure the the SSH agent was running in Windows. In an admin PowerShell:

```
Get-Service -Name ssh-agent | Set-Service -StartupType Manual
Start-Service ssh-agent
```

Then in a *non-admin* PowerShell:

```
ssh-add ~/path/to/key/file 
```

Then re-test your connection (don't need to specify the key now that it's been added):

```
ssh -vT git@github.com
```

The last problem I found was that git in PowerShell was using a different ssh service so the added key above wouldn't be known to git (see [here](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent#troubleshooting-ssh-agent-conflicts-in-windows)). So add this to the .dotfiles/config file:

```
[core]
  sshCommand = 'C:\\Windows\\System32\\OpenSSH\\ssh.exe'
```
