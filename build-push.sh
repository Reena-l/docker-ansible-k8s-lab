#!/bin/bash
set -e
DH_USER=${1:?Usage: ./build-push.sh <dockerhub-user> <version>}
VERSION=${2:?Usage: ./build-push.sh <dockerhub-user> <version>}
IMAGE=$DH_USER/myweb:$VERSION

cat > index.html <<PAGE
<html><body>
<h1>Hello from Reena's lab</h1>
<p>Version $VERSION - deployed by script</p>
</body></html>
PAGE

docker build -t $IMAGE .
docker push $IMAGE
echo "Pushed $IMAGE"
