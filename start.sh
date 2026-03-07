!#/bin/bash 

minikube start \
  --network-plugin=cni \
  --cni=false 

# Install Gateway API
kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.2.0/standard-install.yaml

if cilium status > /dev/null 2>&1; then
  echo "Cilium is already installed"
else
  cilium install \
    --set gatewayAPI.enabled=true \
    --set kubeProxyReplacement=true
fi
