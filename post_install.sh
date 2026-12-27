#!/usr/bin/env bash

declare -a my_containers=(
    "floci/floci:latest"
    "floci/floci-ui:latest"
    "floci/floci-az:latest"
    "floci/floci-gcp:latest"
    "floci/floci-oci:latest"
    "golang:latest"
    "debian:latest"
    "debian:bookworm"
    "busybox:latest"
    "nginx:alpine"
    "redis:alpine"
    "prom/prometheus:latest"
    "postgres:18-alpine"
    "mariadb:latest"
    "grafana/grafana:latest"

)


function pull_docker_containers() {
    for image in ${my_containers[@]}; do
        docker pull "$image"
    done
}

function install_sdkman() {
	curl -s "https://get.sdkman.io" | zsh
}

function install_spicetify() {
    echo "Installing spicetify"
    # Launch spotify and sign in to create prefs dir
    /usr/bin/spotify &

    sudo chmod a+wr /opt/spotify
    sudo chmod a+wr /opt/spotify/Apps -R

    curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/install.sh | sh
    spicetify backup apply
}

function setup_rust_toolchain() {
    rustup default stable
    rustup component add rust-analyzer rust-src
}

function setup_golang_dev_dependencies() {
    # air, sqlc, goose, govuln
    #
    declare -a go_deps=( 
        "github.com/air-verse/air@latest"

    )

    for dep in "${go_deps[@]}"; do
        go install "${dep}"
    done
}


function clean_up(){
	rm install.log
}

setup_golang_dev_dependencies
pull_docker_containers
install_spicetify
setup_rust_toolchain
clean_up
