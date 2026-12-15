Each environment has two files:

- `values.yaml`: settings people change through pull requests.
- `image.yaml`: written only by the Jenkins pipeline. It holds the image digest that
  passed every gate and was signed. Do not edit it by hand.
