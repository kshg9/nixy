# Secrets

This directory is for SOPS-encrypted secrets only.

Do not commit plaintext SSH private keys here.

Expected encrypted file:

```text
secrets/secrets.yaml
```

Expected keys inside `secrets.yaml`:

```yaml
ssh:
  id_ed25519: |
    paste the private SSH key here while editing with sops
  id_ed25519.pub: ssh-ed25519 ...
demo:
  message: hello from sops
```

The installed machine expects its Age private key at:

```text
/persist/etc/sops/age/keys.txt
```

That file must not be committed to Git.
