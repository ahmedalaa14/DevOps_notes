# Git Cheat Sheet & Notes

---

## Table of Contents

- [What is Git?](#what-is-git)
- [Git Basics](#git-basics)
- [Branching & Merging](#branching--merging)
- [Remote Repositories](#remote-repositories)
- [Stashing & Cleaning](#stashing--cleaning)
- [Undoing Changes](#undoing-changes)
- [Tagging](#tagging)
- [Logs & History](#logs--history)
- [Rebasing & Cherry-pick](#rebasing--cherry-pick)
- [Submodules](#submodules)
- [Advanced Topics](#advanced-topics)
- [Useful Configurations](#useful-configurations)
- [Troubleshooting](#troubleshooting)
- [Resources](#resources)

---

## What is Git?

- **Git** is a distributed version control system for tracking changes in source code during software development.
- Allows multiple developers to work on a project simultaneously.
- Every developer has a full copy of the repository.

---

## Git Basics

- `git init` — Initialize a new Git repository in the current directory.
- `git clone <repo_url>` — Clone a remote repository.
- `git status` — Show the working directory status.
- `git add <file>` — Stage file(s) for commit.
- `git add .` — Stage all changes in the current directory.
- `git commit -m "message"` — Commit staged changes with a message.
- `git diff` — Show unstaged changes.
- `git diff --staged` — Show staged changes.
- `git log` — Show commit history.
- `git config --global user.name "Your Name"` — Set global username.
- `git config --global user.email "you@example.com"` — Set global email.

---

## Branching & Merging

- `git branch` — List all branches.
- `git branch <branch>` — Create a new branch.
- `git checkout <branch>` — Switch to a branch.
- `git checkout -b <branch>` — Create and switch to a new branch.
- `git merge <branch>` — Merge a branch into the current branch.
- `git branch -d <branch>` — Delete a branch.
- `git switch <branch>` — Switch branches (modern alternative to checkout).
- `git switch -c <branch>` — Create and switch to a new branch.

---

## Remote Repositories

- `git remote -v` — List remote repositories.
- `git remote add <name> <url>` — Add a new remote.
- `git fetch <remote>` — Download objects and refs from another repository.
- `git pull` — Fetch and merge changes from the remote repository.
- `git push` — Push local changes to the remote repository.
- `git push -u origin <branch>` — Push a branch and set upstream.
- `git remote remove <name>` — Remove a remote.

---

## Stashing & Cleaning

- `git stash` — Stash (save) uncommitted changes.
- `git stash list` — List stashed changes.
- `git stash apply` — Apply the latest stash.
- `git stash pop` — Apply and remove the latest stash.
- `git stash drop` — Remove a stash.
- `git clean -n` — Show files to be removed.
- `git clean -f` — Remove untracked files.

---

## Undoing Changes

- `git checkout -- <file>` — Discard changes in working directory.
- `git restore <file>` — Restore file to last commit (modern alternative).
- `git reset HEAD <file>` — Unstage a file.
- `git reset --hard` — Reset working directory and index to last commit.
- `git revert <commit>` — Create a new commit that undoes the changes from a previous commit.
- `git commit --amend` — Modify the last commit.

---

## Tagging

- `git tag` — List tags.
- `git tag <tagname>` — Create a tag.
- `git tag -a <tagname> -m "message"` — Create an annotated tag.
- `git push origin <tagname>` — Push a tag to remote.
- `git push --tags` — Push all tags.

---

## Logs & History

- `git log` — Show commit logs.
- `git log --oneline --graph --all` — Compact, graphical log.
- `git blame <file>` — Show who changed what and when in a file.
- `git show <commit>` — Show details of a commit.

---

## Rebasing & Cherry-pick

- `git rebase <branch>` — Reapply commits on top of another base tip.
- `git rebase -i <commit>` — Interactive rebase for squashing, editing, or reordering commits.
- `git cherry-pick <commit>` — Apply the changes from a specific commit.

---

## Submodules

- `git submodule add <repo_url> <path>` — Add a submodule.
- `git submodule update --init --recursive` — Initialize and update submodules.
- `git submodule foreach <command>` — Run a command in each submodule.

---

## Advanced Topics

- **.gitignore** — File specifying intentionally untracked files to ignore.
- **Reflog:**  
  - `git reflog` — Show history of HEAD and branch references.
- **Bisect:**  
  - `git bisect start` — Start binary search to find commit that introduced a bug.
- **Hooks:**  
  - Scripts in `.git/hooks/` that run on certain git events (pre-commit, post-merge, etc).
- **Squash Commits:**  
  - Use interactive rebase to squash multiple commits into one.
- **Worktrees:**  
  - `git worktree add <path> <branch>` — Multiple working directories attached to the same repo.
- **Sparse Checkout:**  
  - `git sparse-checkout init/set <patterns>` — Check out only part of a repository.

---

## Useful Configurations

- `git config --global core.editor "vim"` — Set default editor.
- `git config --global merge.tool "meld"` — Set merge tool.
- `git config --global alias.co checkout` — Create alias (e.g., `git co` for `git checkout`).
- `git config --list` — List all config settings.

---

## Troubleshooting

- **Detached HEAD:**  
  - Happens when you checkout a commit instead of a branch.  
  - Solution: `git checkout <branch>` to return to a branch.
- **Merge Conflicts:**  
  - Occur when changes in different branches overlap.  
  - Solution: Manually edit files, then `git add <file>` and `git commit`.
- **Undo Last Commit (keep changes):**  
  - `git reset --soft HEAD~1`
- **Undo Last Commit (discard changes):**  
  - `git reset --hard HEAD~1`
- **Recover Deleted Branch:**  
  - Use `git reflog` to find the commit and recreate the branch.

---

## Resources

- [Official Git Documentation](https://git-scm.com/doc)
- [Pro Git Book](https://git-scm.com/book/en/v2)
- [Atlassian Git Tutorials](https://www.atlassian.com/git/tutorials)

---


