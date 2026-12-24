<div align="center">

# ctlptl

**Manage local Kubernetes clusters declaratively.**

![GitHub Release](https://img.shields.io/github/v/release/tilt-dev/ctlptl?display_name=tag)
![GitHub License](https://img.shields.io/github/license/tilt-dev/ctlptl)

</div>

## About

ctlptl (pronounced "cattle patrol") creates, configures and deletes local
Kubernetes development clusters the way kubectl manages resources. It drives
kind, k3d, minikube or Docker Desktop, and can create a local image registry
and connect it to the cluster.

ctlptl needs a Docker daemon (`docker.io` or Docker's `docker-ce`) and one
cluster tool: `kind` (in the Debian and Ubuntu archives), `k3d` or `minikube`
(both on deb.griffo.io). `kubectl` is used to switch and delete kubeconfig
contexts.

Then:

- `ctlptl create cluster kind --registry=ctlptl-registry`
- `ctlptl get clusters`, `ctlptl get registries`
- `ctlptl apply -f cluster.yaml`, `ctlptl delete -f cluster.yaml`
- `ctlptl delete cluster kind-kind`

**Analytics.** ctlptl sends anonymized usage statistics to tilt-dev. Turn
them off with:

    ctlptl analytics opt out

Bash, zsh and fish completions are included.

**[Read the documentation](https://github.com/tilt-dev/ctlptl#readme)**
