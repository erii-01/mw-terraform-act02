# 🚀 Ejercicios y labs de Terraform

Este repositorio contiene los ejercicios y prácticas de laboratorio del curso de infraestructura como código (IaC) dictado por Mikroways. Se demuestra la aplicación de Terraform para gestionar recursos en entornos de virtualización local y en la nube de AWS.

# 📂 Estructura del repositorio

Los ejercicios están organizados en directorios llamados act02-XX, donde cada directorio corresponde a una sesión de práctica o laboratorio específico.

- **`act02-01`:** Se abarcan los conceptos básicos del lenguaje HCL, incluyendo los bloques required_version y las definiciones de variables. También introduce comandos fundamentales de Terraform como `terraform init` and `terraform apply`.

- **`act02-02`:** Se usan variables locales para definir variables reutilizables. También se centra en el uso de bloques de salida para mostrar información específica del estado de Terraform, como las direcciones IP de diferentes hosts.

- **`act02-03`:** Este ejercicio es una introducción a la creación y el uso de módulos de Terraform. Demuestra cómo estructurar el código en un módulo independiente, definir variables de entrada y devolver resultados.

- **`act02-04`:** Se utilizan utilizan datos locales de Terraform para generar un inventario de Ansible en formato INI o YAML, con la capacidad de seleccionar el formato deseado mediante una variable.

- **`act02-05-1` y `act02-05-2`:** Estos ejercicios utilizan el proveedor libvirt para interactuar con un entorno de virtualización local. Cubren el uso de data sources para consultar información del nodo (libvirt_node_info) y la creación de una máquina virtual a partir de una imagen de cloud.

- **`act02-06`:** Se demuestra cómo crear varias máquinas virtuales a partir de una sola imagen. El concepto principal es el uso de clones enlazados para ahorrar espacio en disco y mejorar la eficiencia, ya que el disco de cada máquina virtual almacena únicamente los cambios de una plantilla base.

- **`act02-07`:** Se utomatiza la creación de recursos AWS (VPC, subredes, instancia EC2) con Terraform.

- **`act02-08-09`:** Se refactoriza el código AWS Terraform de act02-06 en dos módulos separados y reutilizables: uno para recursos de red (vpc, subredes, igw) y otro para recursos de cómputo (ec2, grupos de seguridad, pares de claves). Implementación de las herramientas `tflint` y `terraform-docs` para la calidad y documentación del código.

# Uso del repositorio

Para explorar cualquiera de los ejercicios, navega al directorio correspondiente en la terminal y sigue el flujo de trabajo estándar de Terraform:

```bash
# Navegar a un directorio de ejercicio
cd act02-01

# Inicializar el espacio de trabajo de Terraform y descargar proveedores
terraform init

# Planificar los cambios de infraestructura
terraform plan

# Aplicar los cambios planificados
terraform apply

# Eliminar los recursos creados al finalizar
terraform destroy
```
