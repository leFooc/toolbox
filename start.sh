!#/bin/bash 

minikube start

helm install eg oci://docker.io/envoyproxy/gateway-helm \
  --version v1.3.3 \                        
  -n envoy-gateway-system \             
  --create-namespace           

kubectl apply -f gateway.yaml
