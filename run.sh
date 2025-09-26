#!/bin/bash

WORKDIR=$(pwd)

JFILE="${1:-Jenkinsfile}"

if [ ! -f "$WORKDIR/$JFILE" ]; then
    echo "❌ ERROR: No se encontró '$JFILE' en $WORKDIR"
    exit 1
fi

echo "🚀 running Jenkinsfile  in $WORKDIR with file $JFILE"

docker run --platform linux/amd64 -it --rm \
  --user root \
  -p 8080:8080 -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  jenkins/jenkins:lts
  