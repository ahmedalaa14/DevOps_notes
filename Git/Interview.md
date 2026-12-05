# Git Interview Questions

## Basic Questions

### 1. What is Git?
Git is a distributed version control system used to track changes in files and coordinate work among multiple developers. Every clone contains the full repository history.

### 2. What is the difference between Git and GitHub?
Git is the version control system. GitHub is a hosting platform for Git repositories that also provides collaboration features such as pull requests, issues, actions, and code reviews.

### 3. What is a repository?
A repository is a project directory managed by Git. It contains project files and the `.git` metadata directory that stores history and configuration.

### 4. What is a commit?
A commit is a snapshot of the staged changes in the repository. It has a unique SHA hash and usually includes author, timestamp, and commit message.

### 5. What is the staging area (index)?
The staging area contains changes selected to be included in the next commit. `git add` adds changes to it.

### 6. What is the difference between `git add` and `git commit`?
`git add` moves changes from the working tree into the staging area. `git commit` creates a commit from staged changes.

### 7. What is a branch?
A branch is a movable pointer to a commit. It allows independent development without affecting the default or main branch.

### 8. What is `HEAD`?
`HEAD` represents the currently checked-out commit or, in normal operation, the tip of the current branch.

### 9. What is a remote repository?
A remote is a reference to another copy of the repository, usually hosted on a server. Common remote names include `origin` and `upstream`.

### 10. What is `.gitignore`?
`.gitignore` defines file patterns that Git should not track. It is useful for build artifacts, dependencies, logs, and local configuration files.

### 11. What is the difference between `git fetch` and `git pull`?
`git fetch` downloads remote objects and updates remote-tracking references without changing the local working branch. `git pull` fetches and then merges or rebases the changes into the current branch.

### 12. What is the difference between `git merge` and `git rebase`?
Merge combines histories and can create a merge commit. Rebase reapplies commits onto another base, producing a linear history.

### 13. What is a merge conflict?
A merge conflict occurs when Git cannot automatically combine overlapping changes. The conflicting files must be edited, staged, and committed or rebased/resumed.

### 14. What is `git status` used for?
It shows staged changes, unstaged changes, untracked files, and the relationship of the current branch with its upstream branch.

### 15. What is `git log` used for?
It displays commit history. Useful options include `--oneline`, `--graph`, `--decorate`, and `--all`.

## Intermediate Questions

### 16. What is the difference between `git reset` and `git revert`?
`git reset` moves a branch pointer and can change the index or working tree. `git revert` creates a new commit that reverses changes and is safer for shared history.

### 17. Explain the three `git reset` modes.
- `--soft`: moves HEAD only; staged changes remain staged.
- `--mixed`: moves HEAD and resets the index; changes remain unstaged.
- `--hard`: moves HEAD and resets both index and working tree; tracked changes are discarded.

### 18. What is `git restore` used for?
It restores files from an index or commit and can discard working-directory changes or unstage files.

### 19. What is the difference between `git checkout`, `git switch`, and `git restore`?
`git switch` changes branches, `git restore` restores file contents, and `git checkout` is an older command that can perform both operations and more.

### 20. How do you amend the latest commit?
Use `git commit --amend`. It allows changing the latest commit message or adding newly staged changes.

### 21. What is `git stash`?
It temporarily saves uncommitted tracked changes and optionally untracked files, allowing the working tree to return to a clean state.

### 22. What is the difference between `git stash pop` and `git stash apply`?
`apply` restores the stash but keeps it in the stash list. `pop` applies it and removes it if the operation succeeds.

### 23. What is a tag, and what types does Git support?
A tag is a named reference to a commit. Lightweight tags are simple references, while annotated tags are stored Git objects containing metadata and a message.

### 24. What is `git cherry-pick`?
It applies the changes introduced by one or more selected commits onto the current branch.

### 25. What is `git blame` used for?
It shows the commit and author responsible for each line in a file.

### 26. What is `git bisect`?
It performs a binary search through commits to identify which commit introduced a bug.

### 27. What is a Git hook?
A hook is a script triggered by a Git event, such as a pre-commit check or post-receive deployment. Hooks live in `.git/hooks/` by default.

### 28. What is a detached HEAD state?
It means `HEAD` points directly to a commit instead of a branch. New commits may become unreachable unless a branch is created.

### 29. How do you undo a pushed commit?
Use `git revert <commit>` to add a reversing commit. Avoid rewriting shared branch history with `reset --hard` and force push.

### 30. What is a fork?
A fork is a server-side copy of another repository. It is commonly used to contribute changes through pull requests.

### 31. What is `upstream`?
An upstream is the source repository or branch used as the tracking branch for a local branch.

### 32. How do you set a local branch to track a remote branch?
```bash
git push -u origin branch-name
git branch --set-upstream-to=origin/branch-name
```

### 33. What is a fast-forward merge?
It occurs when the target branch can simply move forward to the tip of the source branch because no divergent commits exist.

### 34. What is a three-way merge?
A merge that combines two branch tips using their merge base, or common ancestor, to calculate the result.

### 35. What is a merge commit?
A commit with two or more parents that records the result of combining branch histories.

## Advanced Questions

### 36. What is interactive rebase used for?
Interactive rebase allows editing, reordering, squashing, dropping, or splitting commits before updating the current branch.

### 37. What is `git reflog`?
The reflog records movements of `HEAD` and branch tips. It is useful for recovering deleted commits or reset changes.

### 38. How can you recover a deleted branch?
Find the branch tip in `git reflog`, then recreate it:
```bash
git branch recovered-branch <commit-sha>
```

### 39. What is a submodule?
A submodule pins another Git repository at a specific commit inside a parent repository.

### 40. What is a Git worktree?
A worktree attaches another working directory to the same repository, allowing work on multiple branches without repeatedly cloning or switching.

### 41. What is sparse checkout?
Sparse checkout allows only a selected subset of repository files to be populated in the working directory.

### 42. What is Git LFS?
Git Large File Storage stores pointers in Git and large file contents in a separate storage system.

### 43. What is the difference between `pull --rebase` and merge on pull?
Pull with rebase reapplies local commits onto the fetched branch tip, keeping history linear. Merge creates a merge commit for diverged histories.

### 44. What is force pushing, and when might it be acceptable?
Force pushing replaces the remote branch with local history. It is generally acceptable only for a private feature branch after rewriting commits, and after coordinating with collaborators.

### 45. What is `--force-with-lease`?
It rejects a force push if the remote branch changed unexpectedly since the local user last fetched it, providing safer protection from overwriting others' work.

### 46. What is a Git object?
Git stores blobs, trees, commits, and annotated tags as objects identified by cryptographic hashes.

### 47. What is a blob, tree, and commit?
- Blob: file contents.
- Tree: directory structure and references to blobs or trees.
- Commit: snapshot metadata and a reference to a tree and parent commit(s).

### 48. How does Git detect content changes?
Git calculates a content hash for files and compares object trees, rather than relying only on timestamps.

### 49. What is `git clean` used for?
It removes untracked files or directories. `-n` previews removals and `-f` performs them.

### 50. How should secrets be removed from Git history?
Remove the secret source, rotate it immediately, remove it from reachable history using a history-rewriting tool, and force-update affected branches. History in forks or caches may require additional cleanup.

## Common Scenario Questions

### 51. How would you undo changes in a file that have not been committed?
Use `git restore <file>` for changes from the current commit, or `git restore --staged <file>` to remove a staged file while keeping working changes.

### 52. How would you fix a merge conflict?
Open conflicted files, choose or combine changes, remove conflict markers, run tests, then stage the resolved files and complete the merge or rebase.

### 53. How would you undo a commit that has already been pushed?
For a shared branch, prefer:
```bash
git revert <commit>
git push
```

### 54. How would you squash the last five commits?
```bash
git rebase -i HEAD~5
```
Choose `squash` or `fixup` for commits to combine, edit the final commit message, and resolve any conflicts.

### 55. How would you find the commit that introduced a bug?
Use binary search:
```bash
git bisect start
git bisect bad
git bisect good <known-good-commit>
```
Test each suggested commit and use `git bisect good` or `git bisect bad` until Git identifies the commit. Finish with `git bisect reset`.

### 56. How would you move a commit accidentally made on `main` to a feature branch?
Create or switch to the feature branch, cherry-pick the commit, then reset or revert the commit from `main` depending on whether it was pushed.

### 57. How would you change the default branch locally?
Use `git branch -m master main` for a local rename, update remote tracking, and coordinate deletion/creation of the remote branch.

### 58. How do you inspect what changed in a commit?
```bash
git show --stat --oneline <commit>
git show <commit>
```

### 59. How do you list and remove a remote?
```bash
git remote -v
git remote remove <name>
```

### 60. How do you see ignored files?
```bash
git status --ignored
git check-ignore -v <file>
```

## Bonus Practical Exercise

1. Initialize a repository and make three commits.
2. Create and switch to a feature branch.
3. Add a file and make two commits.
4. Merge or rebase the branch into `main`.
5. Create an intentional merge conflict and resolve it.
6. Use `git stash` and restore the stash.
7. Amend the latest commit.
8. Revert a pushed commit.
9. Use `git reflog` to locate a previously reset commit.
10. Squash multiple commits using interactive rebase.
