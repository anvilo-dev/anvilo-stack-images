# Stack images

Images that Anvilo's runs start in on a Kubernetes cluster, which builds none itself. Each holds Ubuntu, some languages, the packages and tools a
stack names, and the programs a run needs. None holds anybody's code, settings or secrets, or says who asked for it.

- **Tag:** the SHA-256 of the Dockerfile it was built from. Two stacks that need the same things share one image.
- **Built** by [build.yml](.github/workflows/build.yml), for amd64 and arm64. Its only input is that SHA-256. It fetches the Dockerfile, checks it against
  the hash, builds it in a job that holds no credential, tests it as two ordinary users, and publishes it.
- **Signed** without a stored key, by that workflow:

  ```
  cosign verify ghcr.io/OWNER/NAME:TAG --certificate-oidc-issuer https://token.actions.githubusercontent.com \
    --certificate-identity https://github.com/OWNER/NAME/.github/workflows/build.yml@refs/heads/main
  ```

- **Software in an image** keeps its own licence. Only software that may be redistributed goes in: Ubuntu's `main` and `universe`, and npm packages
  under an open-source licence.
- **Removed** by [remove.yml](.github/workflows/remove.yml), when nobody has needed it for 90 days or it is taken back.

Found something in an image that should not be public? Open an issue that says only the tag, and it is taken back.
