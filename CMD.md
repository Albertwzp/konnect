cloud init
```
cloud-init single --name cc_scripts_user --frequency always
```

Not use dockerhub pull images
```
tee /etc/docker/daemon.json <<-'EOF'                                                                                                                                       
{                       
    "registry-mirrors": [
    "https://docker.m.daocloud.io",
    "https://docker.imgdb.de",
    "https://docker-0.unsee.tech",
    "https://docker.hlmirror.com",
    "https://cjie.eu.org"
    ]
}
EOF
```