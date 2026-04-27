#!/bin/bash

# Script para habilitar el cifrado EBS por defecto en todas las regiones AWS

echo "Habilitando cifrado EBS por defecto en todas las regiones..."

# Lista de regiones AWS (actualizada)
regions=(
  "us-east-1"
  "us-east-2"
  "us-west-1"
  "us-west-2"
  "af-south-1"
  "ap-east-1"
  "ap-south-1"
  "ap-northeast-1"
  "ap-northeast-2"
  "ap-northeast-3"
  "ap-southeast-1"
  "ap-southeast-2"
  "ca-central-1"
  "eu-central-1"
  "eu-west-1"
  "eu-west-2"
  "eu-west-3"
  "eu-south-1"
  "eu-north-1"
  "me-south-1"
  "sa-east-1"
)

# Habilitar cifrado en cada región
for region in "${regions[@]}"; do
  echo "Procesando región: $region"
  aws ec2 enable-ebs-encryption-by-default --region "$region" 2>&1
  
  if [ $? -eq 0 ]; then
    echo "✓ Cifrado habilitado en $region"
  else
    echo "✗ Error al habilitar cifrado en $region"
  fi
done

echo ""
echo "Proceso completado. Verificando estado..."
echo ""

# Verificar el estado en cada región
for region in "${regions[@]}"; do
  status=$(aws ec2 get-ebs-encryption-by-default --region "$region" --query 'EbsEncryptionByDefault' --output text 2>/dev/null)
  echo "$region: $status"
done
