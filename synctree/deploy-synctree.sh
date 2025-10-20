#!/bin/bash

#### namespace 
kubectl create namespace synctree > /dev/null 2>&1

#### secret

#### tls
#kubectl delete secret synctree -n synctree
#kubectl create secret tls synctree --key ./cert/ntuple.com.key.pem --cert ./cert/ntuple.com.crt.pem --namespace=synctree

#### configmap
kubectl delete configmap deploy-configmap --namespace=synctree > /dev/null 2>&1
kubectl create configmap deploy-configmap --from-file=./deploy --namespace=synctree

#### nginx conf
kubectl delete configmap nginx-studio-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-studio-conf --from-file=./conf.d/studio.conf --namespace=synctree
kubectl delete configmap nginx-runtime-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-runtime-conf --from-file=./conf.d/runtime.conf --namespace=synctree
kubectl delete configmap nginx-portal-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-portal-conf --from-file=./conf.d/portal.conf --namespace=synctree
kubectl delete configmap nginx-portal-admin-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-portal-admin-conf --from-file=./conf.d/portal-admin.conf --namespace=synctree
kubectl delete configmap nginx-plan-control-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-plan-control-conf --from-file=./conf.d/plan-control.conf --namespace=synctree
kubectl delete configmap nginx-deploy-agent-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-deploy-agent-conf --from-file=./conf.d/deploy-agent.conf --namespace=synctree
kubectl delete configmap nginx-debugger-conf --namespace=synctree > /dev/null 2>&1
kubectl create configmap nginx-debugger-conf --from-file=./conf.d/debugger.conf --namespace=synctree

#### services
kubectl apply -f ./studio.yaml --namespace=synctree
kubectl apply -f ./runtime.yaml --namespace=synctree
kubectl apply -f ./portal.yaml --namespace=synctree
kubectl apply -f ./plan-control.yaml --namespace=synctree
kubectl apply -f ./deploy-agent.yaml --namespace=synctree
#kubectl apply -f ./rfc.yaml --namespace=synctree
#kubectl apply -f ./debugger.yaml --namespace=synctree
#kubectl apply -f ./dsocket.yaml --namespace=synctree
#kubectl apply -f ./crontab.yaml --namespace=synctree

#### ingress
#kubectl apply -f ./ingress.yaml --namespace=synctree
#kubectl apply -f ./ingress-runtime.yaml --namespace=synctree
#kubectl apply -f ./ingress-others.yaml --namespace=synctree

