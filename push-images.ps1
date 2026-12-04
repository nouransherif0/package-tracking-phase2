# build and push images to docker hub

podman login docker.io


# build all 3 images
podman build -t docker.io/kenzi2103/package-tracking-db:1.0 ./database
podman build -t docker.io/kenzi2103/package-tracking-backend:1.0 ./backend
 podman build -t docker.io/kenzi2103/package-tracking-frontend:1.0 ./frontend


# tag as latest too
podman tag docker.io/kenzi2103/package-tracking-db:1.0 docker.io/kenzi2103/package-tracking-db:latest
podman tag docker.io/kenzi2103/package-tracking-backend:1.0 docker.io/kenzi2103/package-tracking-backend:latest
podman tag docker.io/kenzi2103/package-tracking-frontend:1.0 docker.io/kenzi2103/package-tracking-frontend:latest



# push to docker hub
podman push docker.io/kenzi2103/package-tracking-db:1.0
podman push docker.io/kenzi2103/package-tracking-db:latest
podman push docker.io/kenzi2103/package-tracking-backend:1.0
 podman push docker.io/kenzi2103/package-tracking-backend:latest
podman push docker.io/kenzi2103/package-tracking-frontend:1.0
podman push docker.io/kenzi2103/package-tracking-frontend:latest
