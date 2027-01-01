<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/anvilo-dev/anvilo-stack-images/main/.github/assets/banner-dark.svg">
  <img alt="Anvilo Stack Images" src="https://raw.githubusercontent.com/anvilo-dev/anvilo-stack-images/main/.github/assets/banner-light.svg" width="100%">
</picture>

Anvilo runs coding agents in your Kubernetes cluster. Stack Images give each run the languages, packages and tools your project needs, with no Dockerfile to write.

Images never contain your code, settings, secrets or company name. The package and tool names you add are public.

## Use

Anvilo chooses and builds the image for you when you connect a cluster. To connect one, see [Anvilo Node](https://github.com/anvilo-dev/anvilo-node). You can also use an image of your own.

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/anvilo-dev/anvilo-stack-images/main/.github/assets/how-it-works-dark.svg">
  <img alt="Fetch, build, test, sign, then run on your cluster by digest" src="https://raw.githubusercontent.com/anvilo-dev/anvilo-stack-images/main/.github/assets/how-it-works-light.svg" width="100%">
</picture>

An image's tag is the SHA-256 of the Dockerfile it was built from. Projects with the same needs share one image.

| Detail | Value |
| --- | --- |
| **Base** | Ubuntu 24.04, from a dated package snapshot reviewed monthly |
| **Languages** | .NET, Go, Java, Node.js, PHP, Python, Ruby, Rust |
| **Platforms** | `linux/amd64`, `linux/arm64` |
| **Retention** | Deleted after 90 days without use, and rebuilt when needed |

Images aren't scanned for vulnerabilities, and no SBOM is published yet.

## Verify

Images are signed with [Sigstore](https://www.sigstore.dev) by this repository's build workflow. Replace `<digest>` with the one your cluster runs.

```sh
cosign verify ghcr.io/anvilo-dev/anvilo-stack-images@sha256:<digest> \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity https://github.com/anvilo-dev/anvilo-stack-images/.github/workflows/build.yml@refs/heads/main
```

## Support

Email [support@anvilo.io](mailto:support@anvilo.io). Report vulnerabilities through our [security policy](https://github.com/anvilo-dev/anvilo-stack-images/blob/main/SECURITY.md), not a public issue.

## License

The files in this repository are licensed under the [Apache License 2.0](https://github.com/anvilo-dev/anvilo-stack-images/blob/main/LICENSE). Software in an image keeps its own license.
