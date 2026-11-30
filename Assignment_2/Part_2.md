This is Part 2 branching_and_merging.

Branching and Merging: Branches, merge, rebase; resolving conflicts

**Task11**
>Write the Git commands to:
>• Create a new branch named feature/search and switch to it in a single command.
>• Confirm the current branch.
>• List all local branches.

```bash
git switch -c feature/search
git branch --show-current
git branch
```

>[!Note]
>git switch -c feature/search : This creates the new feature/search branch and switches to it in a single command
>git branch --show-current : This confirms the name of the branch you are currently on
>git branch : This lists all local branches and marks the current branch with a *


**Task12**
>Write the Git commands to:
>• Rename featur/login to feature/login.
>• Delete the local branch feature/signup safely (only if it is fully merged).
>• Delete feature/signup from the remote repository origin.

```bash
git branch -m featur/login feature/login
git branch -d feature/signup
git push origin --delete feature/signup
```

>[!Note]
>git branch -m featur/login feature/login : This renames the misspelled branch to feature/login
>git branch -d feature/signup : This safely deletes the local branch only if it has already been merged
>git push origin --delete feature/signup : This deletes the branch from the remote repository origin


**Task13**
>Write the Git commands to:
>• Switch to main.
>• Merge feature/search so that Git refuses to merge if a fast-forward is not possible.
>• Display the history as a one-line graph to verify the result.

```bash
git switch main
git merge --ff-only feature/search
git log --oneline --graph
```

>[!Note]
>git switch main : This switches back to the main branch
>git merge --ff-only feature/search : This merges feature/search in a straight line and refuses to merge if fast-forward is not possible
>git log --oneline --graph : This displays the commit history as a one-line graph to verify there is no extra merge commit


**Task14**
>Write the Git commands to:
>• Switch to main.
>• Merge feature/reports and always create a merge commit with the message Merge feature/reports into main.
>• Display the graph to confirm the merge commit.

```bash
git switch main
git merge --no-ff feature/reports -m "Merge feature/reports into main"
git log --oneline --graph
```

>[!Note]
>git switch main : This switches to the main branch
>git merge --no-ff feature/reports -m : This merges feature/reports and forces a separate merge commit with the given message
>git log --oneline --graph : This shows the graph confirming the two lines of work joining at the merge commit


**Task15**
>Do the following:
>• Write the command that starts the merge and the command that lists the files with conflicts.
>• Write the final content of the conflicting lines in index.html after resolving the conflict.
>• Write the Git commands to mark the file as resolved and complete the merge.

Start the merge and list conflicted files:
```bash
git merge feature/footer
git status
```

Final content of the conflicting line in `index.html`:
```html
<title>TechSoft Student Portal</title>
```

Mark the file as resolved and complete the merge:
```bash
git add index.html
git commit --no-edit
```

>[!Note]
>git merge feature/footer and git status : This starts the merge and lists index.html as the conflicted file
>index.html : All conflict markers are removed and only the agreed title is kept
>git add index.html and git commit --no-edit : This marks the conflict as resolved and completes the merge with the default merge commit message


**Task16**
>Write the Git commands to:
>• List only the files that are currently in conflict.
>• Cancel the merge and return the repository to the state it was in before the merge started.
>• Verify that the working directory is clean.

```bash
git diff --name-only --diff-filter=U
git merge --abort
git status
```

>[!Note]
>git diff --name-only --diff-filter=U : This lists only the files that are currently unmerged and in conflict
>git merge --abort : This cancels the ongoing merge and restores the repository to its state before the merge started
>git status : This verifies that the working directory is clean


**Task17**
>Write the Git commands to:
>• Switch to feature/profile and rebase it onto main.
>• Display the one-line history to confirm that P1 and P2 now sit after C4.
>• Switch to main and merge feature/profile with a fast-forward.

```bash
git switch feature/profile
git rebase main
git log --oneline
git switch main
git merge --ff-only feature/profile
```

>[!Note]
>git switch feature/profile and git rebase main : This switches to feature/profile and replays its commits on top of the latest main
>git log --oneline : This confirms that P1 and P2 now appear right after C4
>git switch main and git merge --ff-only feature/profile : This moves main forward in a straight line to include the rebased commits


**Task18**
>Do the following:
>• Write the final content of the conflicting line in pricing.c.
>• Write the Git commands to mark the conflict as resolved and continue the rebase.
>• Write the Git command Ishita could use instead if she decided to cancel the whole rebase and return to the state before it started.

Final content of the conflicting line in `pricing.c`:
```c
#define DISCOUNT_RATE 15
```

Mark resolved and continue the rebase:
```bash
git add pricing.c
git rebase --continue
```

Command to cancel the whole rebase instead:
```bash
git rebase --abort
```

>[!Note]
>pricing.c : Conflict markers are removed and the confirmed discount value of 15 is kept
>git add pricing.c and git rebase --continue : This marks the conflict as resolved and resumes the rebase
>git rebase --abort : This cancels the entire rebase and brings the branch back to its original state before the rebase began


**Task19**
>Do the following:
>• Decide whether to merge or rebase in this situation, and justify your choice in two or three sentences.
>• Write the Git commands to bring the latest main into feature/api using your chosen approach and share the result with the team.

**Decision & Justification:**
We should **merge** `main` into `feature/api` instead of rebasing. Because `feature/api` is already pushed and shared with Arun and Kavya, rebasing and force-pushing would rewrite commit hashes and break their local histories. Merging safely brings in the latest changes from `main` without altering any existing commits that teammates already have.

```bash
git fetch origin
git merge origin/main
git push origin feature/api
```

>[!Note]
>git fetch origin : This downloads the latest updates from the remote repository
>git merge origin/main : This merges the latest main changes into feature/api without rewriting shared history
>git push origin feature/api : This shares the updated branch with the rest of the team


**Task20**
>Write the Git commands, in order, to:
>• Create and switch to feature/invoice, then commit your changes to invoice.c with the message Add invoice generation.
>• Fetch the latest changes and merge origin/main into feature/invoice.
>• Resolve the conflict in invoice.c (keep both changes), stage the file, and complete the merge.
>• Push feature/invoice to origin.
>• Switch to main, merge feature/invoice with a merge commit, and push main.
>• Delete feature/invoice locally and on origin.

```bash
# 1.Create branch and commit changes
git switch -c feature/invoice
git add invoice.c
git commit -m "Add invoice generation"

# 2.Fetch latest changes  and merge origin/main  into feature/invoice
git fetch origin
git merge origin/main

# 3.After manually editing invoice.c  to keep both changes and remove conflict markers:
git add invoice.c
git commit --no-edit

# 4.Push feature/invoice to origin
git push -u origin feature/invoice

# 5.Switch to main, update it ,  merge feature/invoice with a  merge commit , and push main
git switch main
git pull origin main
git merge --no-ff feature/invoice -m "Merge feature/invoice into main"
git push origin main

# 6.Delete  feature/invoice locally and on origin
git branch -d feature/invoice
git push origin --delete feature/invoice
```

>[!Note]
>git switch -c, git add, and git commit : This creates the feature branch and commits the invoice changes
>git fetch origin and git merge origin/main : This brings in the teammate's latest changes from main, triggering the conflict in invoice.c
>git add invoice.c and git commit --no-edit : This stages the resolved file and completes the merge on feature/invoice
>git push -u origin feature/invoice : This pushes the feature branch to origin
>git switch main, git pull, git merge --no-ff, and git push : This updates local main, merges the feature with a visible merge commit, and pushes main to origin
>git branch -d and git push origin --delete : This cleans up the finished feature/invoice branch both locally and remotely