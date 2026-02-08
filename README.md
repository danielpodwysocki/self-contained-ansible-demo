# self-contained-ansible-demo

This demos a self-contained, zero-depedency, Ansible executable.
You can find a talk explaining it in more depth here, starting at the 36th minute: https://www.youtube.com/live/cLT8tSGXCDc?si=U9LLpAALs976jbaz&t=2163

It does NOT need an OCI runtime on the host - we only use OCI build specifications to enable reuse fof an Execution Environment.

You can also "plug in" your existing execution environments, assuming you are an AWX/AAP user.


# Tools you need to work with this repo

To run this repo's build, you need:
- Some way to build a container image. Due to its popularity, `docker` is the default used in the Makefile. Feel free to adjust it to tooling of your choice. If you have been at your containarization journey for a while and have the option to do so, I'd recommend you ditch docker for something rootless.

- `skopeo` - I use this to dump the OCI image into an on-disk layout
- `umoci` - this takes the OCI layers and assembles them into a normal, tar-able filesystem.

Any modern enough version of those should work.


With those you can adjust around the files/playbooks however you wish and run:
```
make build/self-contained-ansible-demo
```


## Optional - nix flake

For Nix users, a convenience flake is provided.
To build, simply run:
```
nix develop -c make build/self-contained-ansible-demo
```

If you use direnv, you an `.envrc` that will load Nix is provided.

Note you do not need Nix at all. This is a convenience for Nix users.
All you need are the tools listed above and you'll be able to experiment with this repo just fine.

