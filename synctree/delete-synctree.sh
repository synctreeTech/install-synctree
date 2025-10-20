#!/bin/bash

#### secret
kubectl delete secret private-repo --namespace=synctree

##### configmap
kubectl delete configmap deploy-configmap --namespace=synctree

##### nginx
kubectl delete configmap nginx-studio-conf --namespace=synctree
kubectl delete configmap nginx-runtime-conf --namespace=synctree
kubectl delete configmap nginx-portal-conf --namespace=synctree
kubectl delete configmap nginx-portal-admin-conf --namespace=synctree
kubectl delete configmap nginx-plan-control-conf --namespace=synctree
kubectl delete configmap nginx-deploy-agent-conf --namespace=synctree
kubectl delete configmap nginx-debugger-conf --namespace=synctree

##### services
kubectl delete -f ./studio.yaml --namespace=synctree
kubectl delete -f ./runtime.yaml --namespace=synctree
kubectl delete -f ./portal.yaml --namespace=synctree
kubectl delete -f ./plan-control.yaml --namespace=synctree
kubectl delete -f ./deploy-agent.yaml --namespace=synctree
#kubectl delete -f ./rfc.yaml --namespace=synctree
#kubectl delete -f ./dsocket.yaml --namespace=synctree
#kubectl delete -f ./debugger.yaml --namespace=synctree
#kubectl delete -f ./crontab.yaml --namespace=synctree

##### ingress
#kubectl delete -f ./ingress-runtime.yaml --namespace=synctree
#kubectl delete -f ./ingress-others.yaml --namespace=synctree

