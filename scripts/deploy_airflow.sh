#!/bin/bash
helm repo add apache-airflow https://airflow.apache.org

helm upgrade --install airflow apache-airflow/airflow \
  -n airflow \
  --create-namespace \
  -f airflow/helm/values-common.yaml \
  -f airflow/helm/values-${ENV}.yaml
