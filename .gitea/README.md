# GitHub Sync

`workflows/sync-github.yaml` runs every hour and can also be triggered manually in Gitea Actions.
It clones `https://github.com/damingerdai/health-master.git` anonymously over HTTPS. No SSH key or GitHub token is required.

To enable the workflow:

1. Merge the workflow into GitHub and sync it to the default branch in Gitea, keeping a shared commit history between the two repositories.
2. Enable Actions in the Gitea repository and configure a runner with the `ubuntu-latest` label, Git, and Bash installed.
3. Pushes use the built-in `secrets.GITEA_TOKEN` provided by Gitea Actions; no manually configured secret is needed. The workflow declares `contents: write`. Ensure your Gitea version supports this permission setting and that the repository or owner/organization token permission limits allow repository writes. Target branch protection rules must also allow the push.
4. Run `Sync from GitHub` manually once to verify the configuration.

The destination URL uses the current Gitea instance's `gitea.server_url` and `gitea.repository`, with pushes over HTTP(S).
All branches and tags are synced. GitHub pull request refs, issues, release assets, and other platform data are excluded.
Pushes are atomic and never force updates or delete branches or tags that exist only in Gitea. If histories diverge, tags with the same name differ, or branch protection rejects an update, the entire push fails. Resolve the differences or permissions before retrying.
