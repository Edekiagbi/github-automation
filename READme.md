# GitHub Access Management Scripts

This project contains Bash scripts that interact with the **GitHub API** to manage repository access.  
It demonstrates how to **list users by permission level** and how to **revoke access** for users or teams.

---

## 📦 Prerequisites
- Linux/Ubuntu environment
- `git` installed sudo apt-get install git
- `jq` installed (for parsing JSON)
- A **GitHub Personal Access Token** with scopes:

# chmod 600 gitkey.pem

# ssh -i gitkey.pem ubuntu@107.23.218.164



Export your credentials before running scripts:
```bash
export username="your-github-username"
export token="your-personal-access-token"


1. List Users with Read Access

bash list-user.sh <repo_owner> <repo_name>

bash list-user.sh visibility-forge development-repo

Users with read access to visibility-forge/development-repo:
Abrahamagbi
Edekiagbi
Jkest123
UgoJen

2. List Users with Write Access
bash list-write-users.sh <repo_owner> <repo_name>

bash list-write-users.sh visibility-forge development-repo

Users with write access to visibility-forge/development-repo:
Abrahamagbi
UgoJen

3. Revoke Access

🔹 Revoke a Team
bash revoke-user-access.sh <repo_owner> <repo_name> <target_user_or_team> <type:user|team>

🔹 Revoke a User
bash revoke-user-access.sh visibility-forge development-repo dev-team team





