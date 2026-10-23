# deploy-ci

Container image for CI jobs that deploy over SSH: Alpine with `git`, `rsync`,
`openssh-client` and `python3` already installed, so jobs don't run `apk add` on every
deploy.

```yaml
# GitLab CI
deploy:
  image: ghcr.io/adriadam10/deploy-ci:3.24
  before_script:
    - mkdir -p ~/.ssh && cp "$SSH_KEY" ~/.ssh/id_ed25519 && chmod 600 ~/.ssh/id_ed25519
  script:
    - rsync -a --delete public/ deploy@server.example:/var/www/site/
```

## Tags

- `X.Y`: that Alpine release, with its latest package updates.
- `latest`: the newest Alpine release in this repo.
- `sha-XXXXXXX`: a specific commit of this repo.

Images are built for `linux/amd64` and `linux/arm64`.

## Updates

The workflow runs daily: it checks the published `X.Y` image with `apk list --upgradable`
and rebuilds it only if Alpine has published updates for any of its packages. Each build
runs `apk upgrade`, so the base packages get patched too, not only the four added ones.

Dependabot keeps the Alpine base image and the actions up to date. When it moves the base
to a new Alpine release, the new `X.Y` tag and `latest` start getting updates and the
previous `X.Y` tag stays frozen: move jobs to the new tag when you are ready.

## Notes

- Runs as root, like most CI jobs.
- SSH keys and hosts come from the CI secrets, never from the image.

## License

MIT
