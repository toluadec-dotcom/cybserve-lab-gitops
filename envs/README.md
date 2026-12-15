Each environment has two files:

- `values.yaml`: settings people change through pull requests.
- `image.yaml`: written only by the Jenkins pipeline. It holds the image digest that
  passed every gate and was signed. Do not edit it by hand.

The first `values.yaml` for each environment was printed from Terraform outputs by
`platform/k8s/env-values.sh` in the platform repo, so no ID was copied by hand. The IDs
here (subnets, certificate, secret ARN) are not secrets: using any of them still needs
IAM permission. No passwords, keys or personal IP addresses are kept in this repo.
