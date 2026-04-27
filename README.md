# AWS Service Control Policies (SCPs)

Este repositorio contiene políticas de control de servicios (SCPs) para AWS Organizations.

## Políticas Disponibles

### deny-unencrypted-ec2-volumes.json

**Propósito:** Prevenir la creación de instancias EC2 y volúmenes EBS con discos no cifrados.

**Acciones denegadas:**
- `ec2:RunInstances` - Bloquea el lanzamiento de instancias EC2 con volúmenes no cifrados
- `ec2:CreateVolume` - Bloquea la creación de volúmenes EBS no cifrados

**Condiciones:**
- La política se activa cuando `ec2:Encrypted` es `false`

**Aplicación:**
Esta SCP debe aplicarse a nivel de OU (Organizational Unit) o cuenta específica en AWS Organizations para garantizar que todos los volúmenes EBS estén cifrados.

**Ejemplo de uso:**
```bash
# Aplicar la SCP a una OU
aws organizations attach-policy \
  --policy-id p-xxxxxxxx \
  --target-id ou-xxxx-xxxxxxxx
```

**Nota importante:**
- Esta política no afecta volúmenes ya existentes
- Asegúrate de habilitar el cifrado por defecto en las regiones donde operas

## Scripts

### scripts/enable-ebs-encryption.sh

Script automatizado para habilitar el cifrado EBS por defecto en todas las regiones AWS.

**Uso:**
```bash
cd scripts
./enable-ebs-encryption.sh
```

**Requisitos:**
- AWS CLI instalado y configurado
- Credenciales con permisos `ec2:EnableEbsEncryptionByDefault` y `ec2:GetEbsEncryptionByDefault`

El script:
- Habilita el cifrado EBS por defecto en todas las regiones AWS
- Verifica el estado final de cada región
- Muestra un reporte de éxito/error por región
