#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

curl https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/hack/manifest-templates/provider/kind/values.yaml > ingress-values.yaml

helm upgrade --install ingress-nginx ingress-nginx \
  --repo https://kubernetes.github.io/ingress-nginx \
  --namespace ingress-nginx --create-namespace --values ingress-values.yaml

kubectl -n ingress-nginx get pods

curl localhost

rm ./ingress-values.yaml

message="
    ###############################
    #    CONFIGURATION COMPLETE   #
    # --------------------------- #
    #   Type localhost into your  #
    #   browser you should see a  #
    #           404 error         #
    ###############################"
echo "$message"
