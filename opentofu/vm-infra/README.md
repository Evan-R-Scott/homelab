# Infrastructure Setup

Provisions Ubuntu virtual machines with **Multipass** and automatically connects them to your **Tailscale** network using **OpenTofu**.

## Prerequisites

Before running OpenTofu, ensure the following are installed and configured on your host machine:

- [Multipass](https://canonical.com/multipass/install): verify with `multipass version`
- [OpenTofu](https://opentofu.org/docs/intro/install/): verify with `tofu -version`
- An SSH key pair at `~/.ssh/id_ed25519.pub` (or the path set in `terraform.tfvars`)
- A Tailscale API access token, generated in the Tailscale Admin Console under **Settings → Keys**

## Usage

### 1. Configure `terraform.tfvars`

Update `terraform.tfvars` in this directory to configure your VM specifications:

```hcl
vm_image = "26.04"                                      # version of Ubuntu OS to use
ssh_public_key_path = "~/.ssh/id_ed25519.pub"           # path to SSH public key

vms = {                                                 # one entry per VM, keyed by its name
  "cp-01" = { cpus = 1, disk = "5G", memory = "1G" }
  "wn-01" = { cpus = 1, disk = "5G", memory = "1G" }
}
```

To add a VM, add an entry to `vms`, add the same name under `vms.hosts` in `ansible/hosts.yml`, and run `tofu apply`. Removing an entry destroys that VM, so remove it from `ansible/hosts.yml` too.

### 2. Set Your Tailscale API Key

Export your Tailscale API key in your terminal session:

```bash
export TAILSCALE_API_KEY="<your-tailscale-api-token-here>"
```

Verify the variable is set (prints `set` without showing the key):

```bash
[ -n "$TAILSCALE_API_KEY" ] && echo set
```

### 3. Initialize OpenTofu

Download the required provider plugins and register the local modules:

```bash
tofu init
```

### 4. Validate and Preview Changes

Check your configuration syntax and preview the VMs and Tailscale keys that will be created:

```bash
tofu validate
tofu plan
```

### 5. Deploy Infrastructure

Create the Multipass VMs and join them to your Tailnet (type `yes` when prompted):

```bash
tofu apply
```

## Connecting & Managing VMs

- **SSH directly via Tailscale**
  ```bash
  ssh ubuntu@<vm-name>
  ```
- **Tear down all VMs and revoke the auth keys** (each VM logs out of Tailscale first, which removes its device from the tailnet):
  ```bash
  tofu destroy
  ```
