This is Part 1 git_fundamentals.

Git Fundamentals: Init, clone, add, commit, push, pull;
.gitignore; SSH setup

**Task1**
>Write the Git commands to:
>• Initialise a new Git repository inside the billing-app folder, with main as the first branch.
>• Display the repository status so that the three files are listed as untracked.

```
        git init -b main
        
        git status
```

>[!Note]
>git inti -b main : This helps to intitialize the repository in current directory and set default branch as main
>git status : This displays the current state of working directory and lists the untracked files


**Task2**
>Write the Git commands to:
>• Set the user name to Arjun Kumar and the email to arjun@example.com for every repository
>on this computer.
>• Stage both files.
>• Create the first commit with the message Add initial landing page.

```
        git config --global user.name "Arjun Kumar"

        git config --global user.mail "arjun@gmail.com"

        git add .

        git commit -m "Add initial landing page"
```

>[!Note]
>git config --global user.name and git config --global user.main both are used to config the identitites globally on computer
>git add . is used to track all files 
>git commit -m used to commit to main branch with a commit message

**Task4**
>Write the Git commands to:
>• Clone the repository into a local folder named inventory.
>• Move into that folder.
>• Show the commit history with one line per commit.

```bash
git clone [https://github.com/techsoft/inventory-system.git](https://github.com/techsoft/inventory-system.git) inventory

cd inventory

git log --oneline
```

>[!Note]
>git clone <url> inventory : This clones the remote repository into a folder named inventory instead of the default name
>cd inventory : This moves into the newly cloned inventory folder
>git log --oneline : This shows the commit history with one line per commit


**Task5**
>Write the Git commands to:
>• Connect the local repository to the GitHub repository using the remote name origin.
>• Push the main branch and set it as the upstream branch, so that later git push and git pull need no extra arguments.
>• List the configured remotes to verify the connection.

```bash
git remote add origin git@github.com:karthik/library-app.git

git push -u origin main

git remote -v
```

>[!Note]
>git remote add origin : This connects the local repository to the GitHub repository using the name origin
>git push -u origin main : This pushes the main branch and sets origin/main as the upstream branch
>git remote -v : This lists all configured remotes to verify the fetch and push URLs


**Task6**
>Write the Git commands to:
>• Download the latest remote changes without merging them yet.
>• Review the commits that exist on origin/main but not on the local main.
>• Merge the remote changes into the local main branch.
>• Push the combined result to the remote.

```bash
git fetch origin

git log main..origin/main --oneline

git merge origin/main

git push origin main

```

>[!Note]
>git fetch origin : This downloads the latest changes from origin without merging them into the local branch
>git log main..origin/main --oneline : This shows only the commits present on origin/main that are not in local main
>git merge origin/main : This merges the fetched remote changes into the local main branch
>git push origin main : This pushes the combined commits to the remote repository


**Task7**
>Write the content of the .gitignore file, and then the Git commands to:
>• Check the status to confirm that only main.c, utils.c, audit.log and .gitignore are shown as untracked.
>• Stage and commit these files with the message Add source files and gitignore.

`.gitignore` file content:
```text
config.env
build/
*.log
!audit.log
```

```bash
git status

git add .

git commit -m "Add source files and gitignore"
```

>[!Note]
>.gitignore : Ignores config.env, the build folder, and all .log files, while !audit.log makes an exception to keep tracking audit.log
>git status : This checks that only main.c, utils.c, audit.log, and .gitignore are untracked
>git add . and git commit -m : This stages and commits those files with the given message


**Task8**
>Do the following:
>• Write the Git commands to remove config.env from tracking without deleting the local file, commit the change with the message Stop tracking config.env, and push it.
>• In one or two sentences, explain why adding the file to .gitignore alone did not stop Git from tracking it.
>• In one sentence, state what else Rahul should do about the password that was pushed.

```bash
git rm --cached config.env

git commit -m "Stop tracking config.env"

git push origin main
```

**Explanation:**
Adding `config.env` to `.gitignore` alone did not work because `.gitignore` only ignores untracked files. Since `config.env` was already committed and tracked in the repository, Git continues tracking changes to it until it is removed from the index.

**Recommended Action:**
Rahul should immediately change the database password because the exposed password is still visible in the Git commit history.

>[!Note]
>git rm --cached config.env : This stops Git from tracking config.env while keeping the file safely on the local disk
>git commit -m and git push : This commits the removal from tracking and pushes the update to origin


**Task9**
>Write the commands to:
>• Generate an ed25519 SSH key pair with the comment rahul@example.com.
>• Start the SSH agent and add the new private key to it.
>• Display the public key so it can be copied into the GitHub account settings.
>• Test the SSH connection to GitHub.
>• Change the URL of origin to git@github.com:rahul/payroll.git and verify the change.

```bash
ssh-keygen -t ed25519 -C "rahul@example.com"
eval "$(ssh-agent -s)"

ssh-add ~/.ssh/id_ed25519

cat ~/.ssh/id_ed25519.pub

ssh -T git@github.com

git remote set-url origin git@github.com:rahul/payroll.git

git remote -v
```

>[!Note]
>ssh-keygen : This generates a new ed25519 SSH key pair with the given email comment
>eval "$(ssh-agent -s)" and ssh-add : This starts the SSH agent and loads the private key into it
>cat ~/.ssh/id_ed25519.pub : This prints the public key so it can be copied to GitHub
>ssh -T git@github.com : This tests the SSH connection with GitHub
>git remote set-url origin and git remote -v : This switches origin from HTTPS to SSH and verifies the updated URL


**Task10**
>Do the following:
>• Write the Git commands to add login.css to the last commit and correct the message to Add login page, without creating a new commit. Then show the history to verify.
>• Explain in one or two sentences why this approach should not be used on a commit that has already been pushed to a shared branch.

```bash
git add login.css
git commit --amend -m "Add login page"
git log --oneline
```

**Explanation:**
Amending a commit rewrites the Git history by replacing the old commit with a new commit that has a different hash. If the commit was already pushed to a shared branch, this causes conflicts and breaks the history for teammates who already pulled the original commit.

>[!Note]
>git add login.css : This stages the forgotten login.css file
>   git commit --amend -m : This adds the staged file to the last commit and fixes the commit message without creating a new commit
>  git log --oneline : This verifies that the history still has only one commit above 9f8e7d6 with the corrected message
````