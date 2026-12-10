# cloud-computing-hito-lll

Aprovisionamiento con Infraestructura como Código (IaC) y verificación del Reconciler Pattern.

Ivan Andres Trochez Ramos

# 1. Arquitectura propuesta para el alojamiento de la aplicación Mi Bus en la nube (AWS)

### Objetivo

Aprovisionar la infraestructura deseada para la aplicación Mi Bus con el fin de desplegar, a futuro, los microservicios en la nube. Se propone el siguiente diagrama para entender la operatividad de la infraestructura, observando las redes de conexión, las instancias, la persistencia de datos y los permisos de AWS.

[Arquitectura AWS - Ver documentación](./docs/eu-north-1.pdf)

[Repositorio Aplicación mi bus](https://github.com/andreeus3/cloud-computing-hito-ll)

# 2. Justificación Cloud según NIST SP 800-146

1. **On-demand Self-service**: Terraform nos permitirá crear y destruir infraestructura automáticamente mediante CLI y una configuración declarativa. No es necesaria la intervención humana por parte del proveedor.

2. **Broad Network Access**: Los servicios cuentan con capas privadas para la gestión de la base de datos y una capa pública para la descarga de dependencias, la conexión a Internet y el acceso a los servicios mediante la red.

3. **Resource Pooling**: AWS proporciona recursos de infraestructura compartida que se asignan a los consumidores según sus necesidades.

4. **Rapid Elasticity**: El sistema estará basado en microservicios, los cuales, según la teoría, mediante la creación de un controlador, podrán ajustar su elasticidad según su uso. Esta capacidad no se encuentra implementada en la infraestructura actual.

5. **Measured Service**: Se podrán utilizar AWS CloudWatch y las herramientas de facturación de AWS con el fin de medir los recursos utilizados, los gastos y la operatividad de la infraestructura.

# 3. Actores

1. **Cloud Consumer**: La compañía que se encarga de gestionar Mi Bus como aplicación principal. Se adopta la infraestructura como solución al diseño.

2. **Cloud Provider**: Amazon Web Services (AWS) como proveedor de los servicios en la nube (EC2, RDS, IAM y VPC).

3. **Cloud Broker**: La compañía que actúe como intermediaria en la contratación y gestión de los servicios en la nube. Actualmente, no se contempla este actor en la arquitectura.

4. **Cloud Auditor**: Entidad independiente encargada de auditar la infraestructura. AWS proporciona herramientas y métricas que pueden facilitar este proceso. Adicionalmente, se podrá aplicar un patrón de diseño con el fin de verificar los estados y proporcionar esta información a la empresa encargada de auditar.

5. **Cloud Carrier**: Proveedor responsable de la conectividad de red entre el consumidor y el proveedor de servicios en la nube.

# 4. Despliegue de infraestructura en AWS

### Infraestructura que se creará a partir de la configuración en Terraform

| Nombre | Tipo de recurso | Descripción | Uso |
| --- | --- | --- | --- |
| mibus-bus-ec2 | Amazon EC2 | 1. t4g.small<br>2. ARM64<br>3. Almacenamiento: 10 GiB | Máquina virtual para alojar el contenedor Docker de BusService. |
| mibus-user-ec2 | Amazon EC2 | 1. t4g.small<br>2. ARM64<br>3. Almacenamiento: 10 GiB | Máquina virtual para alojar el contenedor Docker de UserService. |
| mibus-postgres | Amazon RDS | 1. db.t4g.micro<br>2. PostgreSQL 17<br>3. Almacenamiento: 20 GiB gp3 | Alojamiento de las bases de datos. |
| mibus-vpc | Amazon VPC | 10.42.0.0/16 · eu-north-1 | Red de acceso general. |
| mibus-public-subnet | Public Subnet | 10.42.10.0/24 · eu-north-1a | Red de acceso a Internet. |
| mibus-private-subnet | Private Subnet | 10.42.20.0/24 · eu-north-1a | Subred privada para la base de datos PostgreSQL. |
| mibus-private-subnet-secondary | Private Subnet | 10.42.21.0/24 · eu-north-1b | Subred privada secundaria necesaria para la configuración del DB Subnet Group de RDS. |

## 4.1. Comandos de Terraform

- **`terraform state list`**: Comprobación de que no existen recursos desplegados y registrados en el estado de Terraform en ese momento.

- **`terraform init`**: Inicializa el entorno de trabajo de Terraform, preparando los componentes y las dependencias necesarias para gestionar la arquitectura.

**RESULT: Terraform has been successfully initialized!**

- **`terraform fmt -recursive`**: Aplica las convenciones de formato de Terraform a todos los archivos de configuración, incluyendo los módulos, mejorando su legibilidad.

- **`terraform validate`**: Comprueba que la configuración de Terraform tenga una sintaxis correcta y sea internamente consistente.

**RESULT: Success! The configuration is valid.**

- **`terraform plan -out=initial.tfplan`**: Genera el plan de ejecución que permitirá llevar a cabo la creación de nuestra arquitectura.

- **`terraform apply initial.tfplan`**: Ejecuta las operaciones definidas en el plan de ejecución, interactuando con las API de AWS.

### Creación de Configuration Drift

El Configuration Drift es la desviación de la configuración que se produce en la infraestructura cuando su estado real deja de coincidir con el estado deseado definido mediante IaC.

Para comprobar este comportamiento, se modifica manualmente el nombre de una de las instancias EC2 desde la consola de AWS.

| Servicio | Estado deseado | Estado modificado |
| --- | --- | --- |
| Amazon EC2 | mibus-bus-ec2 | mibus-bus-modified |

- **`terraform plan -detailed-exitcode -out=reconciliation.tfplan`**: Genera el plan de reconciliación, identificando las diferencias entre el estado real de la infraestructura y el estado deseado.

  - **`-detailed-exitcode`**: Devuelve un código que permite identificar si existen cambios pendientes.

    | Código | Descripción |
    | --- | --- |
    | 0 | No existen cambios pendientes. |
    | 1 | Se ha producido un error. |
    | 2 | Existen cambios pendientes. |

  - **`-out`**: Guarda el plan de reconciliación para su posterior ejecución.

### Corrección de la AMI dinámica

Durante la generación del plan de reconciliación, Terraform detectó una actualización de la AMI proporcionada por AWS Systems Manager, lo que provocaba que el plan propusiera el reemplazo de las dos instancias EC2.

**Resultado del plan inicial:**

```text
Plan: 2 to add, 0 to change, 2 to destroy.
```

Para evitar la destrucción de las instancias, se modificó la configuración del módulo Compute, sustituyendo la referencia dinámica de la AMI por una variable que contiene el identificador de la imagen utilizada actualmente.

Una vez realizada la modificación, se generó nuevamente el plan de reconciliación.

- **`terraform plan -detailed-exitcode -out=reconciliation-fixed.tfplan`**: Genera el plan de reconciliación corregido, evitando el reemplazo de las instancias EC2.

**Resultado parcial:**

```text
# module.compute.aws_instance.bus will be updated in-place
~ resource "aws_instance" "bus" {
    ~ tags = {
        ~ "Name" = "mibus-bus-modified" -> "mibus-bus-ec2"
      }
    ~ tags_all = {
        ~ "Name" = "mibus-bus-modified" -> "mibus-bus-ec2"
      }
  }
```

**Resultado del plan:**

```text
Plan: 0 to add, 2 to change, 0 to destroy.
```

Las dos modificaciones corresponden a la recuperación del nombre original de la instancia BusService y al cambio de la clasificación del atributo AMI como dato sensible en ambas instancias. El identificador de la AMI se mantiene sin cambios.

### Aplicación del Reconciler Pattern

- **`terraform apply reconciliation-fixed.tfplan`**: Aplica los cambios definidos en el plan de reconciliación corregido, recuperando el estado deseado de la infraestructura sin destruir las instancias existentes.

- **`terraform plan -detailed-exitcode`**: Verifica que el estado real de la infraestructura coincida con el estado deseado.

El resultado esperado es que no existan cambios pendientes y que el código de salida sea igual a 0.

### Destrucción de la infraestructura

- **`terraform plan -destroy -out=final-destroy.tfplan`**: Genera el plan de destrucción de la infraestructura para evitar el consumo innecesario de recursos y créditos de AWS.

- **`terraform apply final-destroy.tfplan`**: Ejecuta las operaciones de destrucción definidas en el plan previamente generado.