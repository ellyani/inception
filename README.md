# Inception

A small web infrastructure built with Docker Compose, made for the Inception project at 1337 Coding School (42 Network).

Three services, each in its own container built from its own Dockerfile:

| Service   | Role                                        |
|-----------|---------------------------------------------|
| nginx     | The only entry point, HTTPS on port 443 with TLS 1.2 / 1.3 |
| WordPress | PHP-FPM with WordPress, installed and configured with WP-CLI |
| MariaDB   | The WordPress database                      |

The containers talk over a private Docker network. The database and the WordPress files are kept in two volumes stored in `/home/sellyani/data`.

## Run it

```sh
cp srcs/.env.example srcs/.env   # then fill in your own values
make
```

Then open https://sellyani.42.fr (point the domain to `127.0.0.1` in `/etc/hosts`).

## Make targets

| Command      | What it does                                   |
|--------------|------------------------------------------------|
| `make`       | Build the images and start the containers      |
| `make down`  | Stop the containers                            |
| `make clean` | Stop the containers and remove the volumes     |
| `make fclean`| Also delete the data folders on the host       |
| `make re`    | Full clean, then start again                   |
| `make logs`  | Show the containers' logs                      |
