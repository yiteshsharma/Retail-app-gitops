# Retail App GitOps

This repository contains the Helm charts and Argo CD configuration for the Retail application.

## Repository responsibilities

- Helm charts for catalog, carts, checkout, orders, and UI
- Environment-specific UI values
- Argo CD Applications and ApplicationSet
- Deployment promotion state

Application source code, Dockerfiles, tests, and CI workflows remain in the Retail application repository.

## Apply the ApplicationSet

```bash
GITOPS_REPO_URL=https://github.com/YOUR_ORG/Retail-app-gitops.git ./apply-retail-microservices.sh
```

## Promotion model

The shared AWS infrastructure remains reused across development, staging, and production. GitOps values can promote an application image independently to each environment.

## GitHub and Argo CD Setup

1. **Fork the Repository**: Begin by forking the Retail-app-gitops repository to your own GitHub account. This will create a copy of the repository under your GitHub username.

2. **Clone the Repository**: Clone your forked repository to your local machine using the following command:
   ```bash
   git clone https://github.com/YOUR_ORG/Retail-app-gitops.git
   ```

3. **Configure Remotes**: Navigate into the cloned repository and configure the original repository as a remote called `upstream`:
   ```bash
   cd Retail-app-gitops
   git remote add upstream https://github.com/ORIGINAL_OWNER/Retail-app-gitops.git
   ```

4. **Create a Branch**: Create a new branch for your changes. It's good practice to use a descriptive name for the branch:
   ```bash
   git checkout -b my-feature-branch
   ```

5. **Make Changes and Commit**: Make the necessary changes to the Helm charts or Argo CD configurations. After making changes, commit them with a descriptive commit message:
   ```bash
   git add .
   git commit -m "Add new feature"
   ```

6. **Push Changes**: Push your changes to your forked repository on GitHub:
   ```bash
   git push origin my-feature-branch
   ```

7. **Create a Pull Request**: Go to the original Retail-app-gitops repository on GitHub. You should see a prompt to create a pull request for your recently pushed branch. Click on it and provide a clear description of the changes you made.

8. **Review and Merge**: Once the pull request is approved, it can be merged into the main branch of the original repository. If you have write access, you can merge it yourself; otherwise, an administrator will merge it for you.

9. **Syncing Changes**: To keep your fork up-to-date with the original repository, regularly sync the `upstream` remote and merge changes into your fork:
   ```bash
   git checkout main
   git fetch upstream
   git merge upstream/main
   git push origin main
   ```

10. **Argo CD Configuration**: Ensure that your Argo CD is configured to track the correct branch and path of your Helm charts in the repository. This is crucial for automated deployments to work seamlessly.
