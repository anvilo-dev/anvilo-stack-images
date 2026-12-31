# Security policy

Email [support@anvilo.io](mailto:support@anvilo.io) with **Security** in the subject. Please don't open a public issue.

Include the image's tag or digest, what you found, and how to reproduce it. Leave out secrets and personal data.

Tell us in particular about:

- An image that contains something private, such as source code, a credential or an internal name
- A way to publish, replace or sign an image without going through `build.yml` on `main`
- A weakness in this repository's workflows or scripts

For a flaw in third-party software in an image, tell that project first, and us if the image needs to be withdrawn. A withdrawn image is no longer given to new runs and is deleted from the registry. Copies already pulled may remain in a cluster's cache.
