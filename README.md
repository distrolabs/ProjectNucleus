# ProjectNucleus
(Nucleus, codename for the immutable ArctineOS), a project to make ArctineOS usable with OSTree instead of composefs

# :warning: Important
Please don't report bugs to the ArctineOS repository if you experience issues that are ProjectNucleus' fault. Report them here instead, it helps keep things organised. 

# Installation

## Prerequisites:
- Must be on an OSTree installation
- `bootc` must be installed
- At least 300MB of free space available in /boot

## 1. Via OSTree stateroot (Tested, recommended)

This method deploys ProjectNucleus alongside your existing OSTree deployments.

### Step 1: Setup

First, start by downloading ProjectNucleus to your OSTree repository:

```bash
$ sudo ostree container image pull /ostree/repo ostree-unverified-registry:ghcr.io/distrolabs/projectnucleus:latest
```

If it fails and exits with:
```
error: Importing: Parsing layer blob sha256:abcdefghijklmnopqrstuvwxyz1234567890abcdefghijklmnopqrstuvwxyz12: error: Cannot write to repository: Read-only file system: Processing tar: Failed to commit tar: ExitStatus(unix_wait_status(256))
```

remount /sysroot as read-write:

```bash
$ sudo mount -o remount,rw /sysroot
```

then try again.

Check for the ProjectNucleus ref using this command:
```bash
$ ostree refs ostree/container/image | grep nucleus
```

The expected output is:
```
docker_3A__2F__2F_ghcr_2E_io/distrolabs/projectnucleus_3A_latest
```

Before deploying the ref, initialise a new stateroot for ProjectNucleus if you haven't already (the example says nucleus, but name it anything you can/ostree allows you to):

```bash
$ sudo ostree admin os-init nucleus
```

Finally, deploy ProjectNucleus to that stateroot.

```
$ sudo ostree admin deploy \
  --os=nucleus # This is where the stateroot name goes \
  --karg-proc-cmdline \
  --karg="rhgb" \
  ostree/container/image/docker_3A__2F__2F_ghcr_2E_io/distrolabs/projectnucleus_3A_latest
```

### Step 2: Auto-mount /boot

When booting into ProjectNucleus, proceed normally with the initial setup.

When you sign in to the desktop, first open GNOME Disks, navigate to the disk you booted into and select the partition that would normally be mounted as /boot.

Go to the cogwheels (for more options) and select **Edit Mount Options...*

Uncheck **User Session Defaults** and enable **Mount at system startup**.

Under "Identify as", select the option that either starts with "UUID=" or "/dev/disk/by-uuid/"

For mount options, set the following: `nosuid,nodev,x-gvfs-show`

Set the mount point to /boot, click OK and enter your password.

Click the "play"-formed button to mount the partition.

### Step 3: Setting ref to ProjectNucleus and finishing

Finally, open Ptyxis (the terminal) and enter this command:

```bash
$ sudo bootc switch ghcr.io/distrolabs/projectnucleus:latest
```

Wait for it to complete, then reboot into the staged deployment.

When all of that is done, you should now have a successful installation of ProjectNucleus on your device, while still keeping your other OSTree deployments.

## 2. Via bootc (Untested)

If you have no overlaid packages and wish to switch on your main stateroot, run the following:

```bash
sudo bootc switch ghcr.io/distrolabs/projectnucleus:latest
```
