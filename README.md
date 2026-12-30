# dotfiles
I followed [this guide](https://www.atlassian.com/git/tutorials/dotfiles) to
create a bare git repo on the side to manage my configuration files.

First I created a repo on github, then cloned it to my machine using the instruction below for setting it up on a new machine.

The directory name `.dotfiles` is in the `.gitignore` file.

Remember to use the config alias to add files, commit them, etc.

## Starting on a new machine
From a non-admin PowerShell terminal, install git using WinGet, if you haven't already.

```
winget install Git.Git
```

This installs GitBash, which we'll open and work from. Create a new SSH key pair in GitBash:

```
ssh-keygen -t ecdsa -b 384 -C "my email"
```

Use the default key file location and use the appropriate passphrase.

Ensure you add the key to my github account, see [help](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).

Run ssh-agent and add that key:

```
eval "$(ssh-agent -s)"
ssh-add -L
# This should show no keys
ssh-add ~/.ssh/id_ecdsa
ssh-add -L
# This should now show the above key
```

Test ssh key with: `ssh -vT git@github.com` and you should see "Hi mrsmond! You've successfully authenticated"

However, because $HOME for Emacs on Windows is `C:\Users\<user>\AppData\Roaming` we'll have to change directory because $HOME for GitBash is `C:\Users\<user>`, then get the bare repo into the `.dotfiles` directory:

```
cd AppData/Roaming
git clone --bare  git@github.com:mrsmond/dotfiles.git .dotfiles
```

Create the following alias. Note that this is already set in .bash_aliases which will be checked out, but saves a bit of typing now.

```
alias config='git --git-dir=$HOME/AppData/Roaming/.dotfiles --work-tree=$HOME/AppData/Roaming'
```

Make sure the username is the same as the repo so I don't use my work details:

```
config config user.name "mrsmond"
config config user.email "my email"
```

Check out this branch:

```
config checkout -b ast_windows
```

To only track files I've added, which is part of the trick of this method:

```
config config --local status.showUntrackedFiles no
```

Then `config status` should show a clean repo.
