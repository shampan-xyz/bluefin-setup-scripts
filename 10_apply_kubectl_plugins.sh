#!/bin/bash

git clone <link-to-kubectl-plugins-repo> ~/.local/code/kubectl-plugins

#Symlink them to ~/.local/bin
ln -s ~/.local/code/kubectl-plugins/kubectl-getall $HOME/.local/bin
ln -s ~/.local/code/kubectl-plugins/kubectl-rsync-pod $HOME/.local/bin
ln -s ~/.local/code/kubectl-plugins/kubectl-rsync-pvc $HOME/.local/bin
ln -s ~/.local/code/kubectl-plugins/kubectl-rsync-hostpath $HOME/.local/bin
