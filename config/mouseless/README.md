This allows us to control the mouse using a keyboard, in case we don't want to
have a separate device for that purpose.

Obtain mouseless from Github at <https://github.com/jbensmann/mouseless>.
I was able to just use a precompiled binary from the releases. 

Copy the executable into place.

```
cp mouseless ~/.local/bin/
```

Copy the configuration file into place.

```
mkdir -p ~/.config/mouseless
cp config.yaml ~/.config/mouseless/
```

See the mouseless repo for additional setup to:

- Run as user without sudo
- Make it a user service that can be autostarted

