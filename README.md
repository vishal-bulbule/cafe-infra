# cafe-infra
Terraform CI/CD with drift detection on Google Cloud (TechTrapture demo)

## Start from the same files as the video

`main` holds the finished Terraform pipeline and drift check from Ep 9. The video starts from an almost empty repo, so do not code along on `main`. Fork this repo on GitHub (Fork button, top right), then clone **your fork** at the start tag:

```bash
git clone --branch ep09-start https://github.com/YOUR_GITHUB_USER/cafe-infra
cd cafe-infra
git switch -c my-work      # a tag checkout is detached; this gives you a branch to commit and push on
```

The `ep09-start` tag holds only this README. You type the terraform/ folder and the two workflows on camera, and you replace our project, bucket and environment names with your own.
