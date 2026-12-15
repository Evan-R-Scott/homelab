# Infrastructure Setup

Provisions Ubuntu virtual machines with **Multipass** and automatically connects them to your **Tailscale** network using **OpenTofu**.

## Prerequisites

Before running OpenTofu, ensure the following are installed and configured on your host machine:

1. **Multipass** (`multipass version`)
2. **OpenTofu** (`tofu -version`)
3. **SSH Key Pair** (`~/.ssh/id_ed25519.pub` or the path configured in `terraform.tfvars`)
4. **Tailscale API Access Token** (generated from your Tailscale Admin Console under **Settings → Keys**)

## Usage

### 1. Configure `terraform.tfvars`

Update `terraform.tfvars` in this directory to configure your VM specifications:

```hcl
vm_image = "24.04"                                      # version of Ubuntu OS to use
ssh_public_key_path = "~/.ssh/id_ed25519.pub"           # path to SSH public key

vms = {                                                 # one entry per VM, keyed by its name
  "cp-01" = { cpus = 1, disk = "5GiB", memory = "1GiB" }
  "wn-01" = { cpus = 1, disk = "5GiB", memory = "1GiB" }
}
```

To add a VM, add an entry to `vms`, add the same name under `vms.hosts` in `hosts.yml`, and run `tofu apply`. Removing an entry destroys that VM, so remove it from `hosts.yml` too.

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

* **SSH directly via Tailscale**
  ```bash
  ssh ubuntu@<vm-name>
  ```
* **Tear down all VMs and revoke the auth keys** (each VM logs out of Tailscale first, which removes its device from the tailnet):
  ```bash
  tofu destroy
  ```
