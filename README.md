# SwapShelf

## 1. Descripción del proyecto

SwapShelf es una plataforma para intercambiar libros, juegos de mesa y videojuegos de segunda mano entre usuarios. El objetivo es facilitar la reutilización de productos, reducir el desperdicio y ayudar a los usuarios a encontrar artículos que necesitan.

La plataforma permite publicar artículos disponibles, crear listas de deseos, encontrar coincidencias entre usuarios y gestionar propuestas de intercambio.

## 2. Problema y oportunidad

Muchos libros y juegos que todavía están en buen estado dejan de utilizarse porque sus propietarios ya no los necesitan. Al mismo tiempo, otras personas buscan esos mismos productos, pero no siempre quieren comprarlos nuevos.

SwapShelf conecta a las personas que quieren ofrecer artículos con quienes desean obtenerlos, fomentando la reutilización y la economía circular.

## 3. Modelo de negocio

La plataforma podrá utilizar un modelo freemium:

- **Plan gratuito:** publicar artículos, buscar productos y proponer intercambios.
- **Créditos internos opcionales:** facilitar intercambios cuando dos usuarios no desean intercambiar artículos directamente.
- **Plan premium futuro:** funciones adicionales, como alertas personalizadas y mayor visibilidad de los anuncios.

Los créditos serán internos a la plataforma y no representarán dinero real. Los pagos reales quedan fuera del alcance de la primera versión.

## 4. Casos de uso principales

1. Un usuario publica un libro o juego que quiere intercambiar.
2. Otro usuario registra un artículo que desea conseguir.
3. El sistema identifica posibles coincidencias entre artículos ofrecidos y listas de deseos.
4. Un usuario propone un intercambio.
5. El otro usuario acepta o rechaza la propuesta.
6. Los participantes confirman la finalización del intercambio.
7. La plataforma actualiza el estado de los artículos y, cuando corresponda, los créditos internos.

## 5. Arquitectura de referencia

La primera versión utiliza una arquitectura basada en dos servicios independientes:

- **Catalog Service:** gestiona artículos, disponibilidad, listas de deseos y coincidencias.
- **Exchange Service:** gestiona propuestas, estados de los intercambios, confirmaciones y créditos internos.

Cada servicio expondrá una API REST. PostgreSQL almacenará los datos persistentes. Docker y Docker Compose facilitarán la ejecución local de los componentes.

```mermaid
flowchart TD
    U["Usuario"]
    API["API REST - FastAPI"]
    C["Catalog Service"]
    E["Exchange Service"]
    DB1[("PostgreSQL - Catalogo")]
    DB2[("PostgreSQL - Intercambios")]

    U -->|"HTTPS / JSON"| API
    API -->|"HTTP / REST / JSON"| C
    API -->|"HTTP / REST / JSON"| E
    C -->|"SQL"| DB1
    E -->|"SQL"| DB2
    C <-->|"HTTP / REST / JSON"| E
```

La arquitectura podrá evolucionar hacia despliegues en Kubernetes, infraestructura como código, integración y entrega continuas y monitorización.

## 6. Tecnologías

- Python
- FastAPI
- PostgreSQL
- Docker y Docker Compose
- pytest
- GitHub Actions

## 7. API REST prevista

### Catalog Service

| Método | Endpoint      | Descripción                |
| ------ | ------------- | -------------------------- |
| POST   | `/items`      | Crear un artículo          |
| GET    | `/items`      | Consultar artículos        |
| GET    | `/items/{id}` | Consultar un artículo      |
| PATCH  | `/items/{id}` | Actualizar un artículo     |
| POST   | `/wishlists`  | Añadir un deseo a la lista |
| GET    | `/matches`    | Consultar coincidencias    |

Ejemplo de solicitud para crear un artículo:

```json
{
  "title": "El principito",
  "category": "book",
  "condition": "good",
  "description": "Libro en buen estado"
}
```

### Exchange Service

| Método | Endpoint                  | Descripción                        |
| ------ | ------------------------- | ---------------------------------- |
| POST   | `/exchanges`              | Crear una propuesta                |
| GET    | `/exchanges/{id}`         | Consultar una propuesta            |
| POST   | `/exchanges/{id}/accept`  | Aceptar una propuesta              |
| POST   | `/exchanges/{id}/confirm` | Confirmar la finalización          |
| POST   | `/exchanges/{id}/cancel`  | Cancelar una propuesta             |
| GET    | `/users/me/credits`       | Consultar los créditos del usuario |

Las operaciones de intercambio seguirán reglas de negocio para impedir transiciones de estado inválidas y evitar movimientos duplicados de créditos.

### Ejemplo de solicitud para añadir un deseo

`POST /wishlists`

```json
{
  "item_title": "El principito",
  "category": "book"
}
```

### Ejemplo de consulta de coincidencias

`GET /matches`

Esta operación utiliza los criterios de la lista de deseos y los artículos disponibles del usuario para encontrar posibles coincidencias. No requiere un cuerpo JSON en la solicitud.

Ejemplo de respuesta:

```json
{
  "matches": [
    {
      "item_id": 12,
      "title": "El principito",
      "category": "book",
      "condition": "good"
    }
  ]
}
```

### Ejemplo de solicitud para crear una propuesta de intercambio

`POST /exchanges`

```json
{
  "offered_item_id": 12,
  "requested_item_id": 25,
  "message": "¿Te interesa intercambiar estos artículos?"
}
```

### Ejemplo de solicitud para confirmar un intercambio

`POST /exchanges/{id}/confirm`

```json
{
  "confirmation": true
}
```

### Consideraciones sobre la API

- Las solicitudes y respuestas que contienen datos utilizarán JSON y el tipo de contenido `application/json`.
- Los endpoints que modifican datos requerirán validación de campos y autorización del usuario correspondiente.
- Las respuestas utilizarán códigos HTTP adecuados, como `200 OK`, `201 Created`, `400 Bad Request`, `401 Unauthorized`, `404 Not Found` y `422 Unprocessable Entity`, según el resultado de la operación.
- Los campos mostrados son ejemplos del contrato previsto de la API y podrán ajustarse durante la implementación.

## 8. Características del cloud computing según NIST SP 800-145

- **Autoservicio bajo demanda:** los usuarios gestionan sus anuncios y listas de deseos sin intervención manual del administrador. La infraestructura podrá aprovisionarse mediante automatización.
- **Acceso amplio a la red:** la plataforma se utilizará mediante una API HTTP y, en el futuro, una interfaz web accesible desde distintos dispositivos.
- **Agrupación de recursos:** los servicios podrán ejecutarse en infraestructura compartida del proveedor cloud y utilizar recursos comunes de computación y almacenamiento.
- **Elasticidad rápida:** el número de instancias de los servicios podrá ajustarse a la demanda cuando la infraestructura lo permita.
- **Servicio medido:** se recopilarán métricas de solicitudes, latencia, errores y uso de recursos para analizar el consumo y el rendimiento.

Estas características describen los objetivos de la solución cloud; su implementación se realizará progresivamente en los siguientes hitos.

## 9. Actores según NIST SP 500-292

El modelo de referencia NIST SP 500-292 identifica los actores que participan en el ecosistema cloud. En SwapShelf, estos roles se interpretan de la siguiente manera:

- **Consumidor cloud:** el equipo de desarrollo utiliza los recursos cloud para desplegar y ejecutar SwapShelf. Los usuarios finales consumen las funcionalidades de la plataforma, pero no necesariamente utilizan directamente los servicios de infraestructura cloud. **Impacto económico:** los costes de infraestructura y servicios contratados deben ajustarse al presupuesto del proyecto. La automatización puede reducir el esfuerzo manual y los costes operativos.

- **Proveedor cloud:** la empresa que proporciona recursos de computación, almacenamiento, redes y, cuando corresponda, servicios gestionados. **Impacto económico:** ofrece un modelo de pago según los recursos contratados o consumidos, lo que puede reducir la inversión inicial en hardware. Sin embargo, un crecimiento no controlado del consumo puede aumentar los costes recurrentes.

- **Broker cloud (intermediario):** no se contempla en la versión inicial de SwapShelf. En el futuro, podría ayudar a comparar, combinar o gestionar servicios de diferentes proveedores. **Impacto económico:** podría facilitar la selección de servicios con una mejor relación entre precio y prestaciones, aunque añadiría posibles costes de intermediación y complejidad de gestión.

- **Auditor cloud:** una entidad independiente podría evaluar la seguridad, el rendimiento, la gestión de datos y el cumplimiento de los requisitos aplicables. **Impacto económico:** las auditorías pueden generar costes de evaluación y corrección, pero también ayudan a reducir riesgos, evitar incidentes y mejorar la confianza en la plataforma.

- **Operador cloud:** en el contexto operativo del proyecto, es el equipo responsable de desplegar, configurar, mantener y supervisar los servicios. Esta función operativa se distingue de los roles formales del modelo NIST. **Impacto económico:** la automatización de despliegues, pruebas y monitorización puede reducir el tiempo de mantenimiento y los errores humanos, aunque requiere una inversión inicial de desarrollo y configuración.

En conclusión, el modelo cloud permite a SwapShelf comenzar con una infraestructura ajustada a sus necesidades y aumentar su capacidad a medida que crezca el número de usuarios. La viabilidad económica dependerá de controlar el consumo de recursos, automatizar las operaciones y revisar periódicamente los costes.

**Nota sobre el modelo de referencia:** NIST SP 500-292 denomina _Cloud Carrier_ al actor encargado de proporcionar conectividad y transporte de servicios cloud. En este proyecto se mantiene el término «Operador cloud» utilizado en el enunciado de la asignatura para describir la responsabilidad operativa del equipo.

## 10. Seguridad y fiabilidad

La solución tendrá en cuenta los siguientes aspectos:

- Validación de los datos recibidos por la API.
- Autenticación y autorización de usuarios.
- Almacenamiento seguro de contraseñas.
- Uso de variables de entorno para configurar secretos.
- Control de permisos y principio de mínimo privilegio.
- Pruebas automatizadas y registro de errores.
- Copias de seguridad de los datos persistentes.

Los créditos internos requerirán operaciones consistentes e idempotentes para evitar movimientos duplicados.

## 11. Organización del desarrollo

El trabajo se organiza mediante GitHub Issues, GitHub Projects y Pull Requests. Las funcionalidades se dividen en historias de usuario con criterios de aceptación.

La integración continua se gestiona mediante GitHub Actions, que ejecuta comprobaciones de calidad, pruebas unitarias y de integración, y la construcción y publicación de imágenes Docker.

El desarrollo sigue una estrategia basada en ramas independientes, revisión de cambios mediante Pull Requests y commits semánticos.

## 12. Empaquetado Cloud Native e integración continua

La aplicación se ha preparado para ejecutarse en contenedores Docker mediante dos imágenes independientes:

- **Catalog Service:** imagen `ghcr.io/matheusazvs/swapshelf-catalog`.
- **Exchange Service:** imagen `ghcr.io/matheusazvs/swapshelf-exchange`.

Cada servicio dispone de un Dockerfile multi-stage basado en Python 3.12 slim y se ejecuta con un usuario no privilegiado.

Se ha elegido la imagen `python:3.12-slim` porque proporciona el entorno de ejecución de Python necesario con un tamaño reducido respecto a la imagen estándar. Esta elección contribuye a reducir el tamaño de las imágenes y la superficie potencial de ataque, manteniendo la compatibilidad con las dependencias del proyecto.

El entorno local se gestiona mediante Docker Compose e incluye cuatro contenedores:

- Catalog Service.
- Exchange Service.
- Base de datos PostgreSQL para Catalog.
- Base de datos PostgreSQL para Exchange.

Cada base de datos dispone de su propio volumen persistente y red aislada. Las variables de configuración se gestionan mediante un fichero `.env`, con un `.env.example` como plantilla.

Se ha configurado un workflow de GitHub Actions (`.github/workflows/ci.yml`) que ejecuta:

- Análisis estático del código con Ruff.
- Validación de los Dockerfiles con Hadolint.
- Pruebas unitarias.
- Pruebas de integración con Docker Compose.
- Construcción y publicación de las imágenes Docker en GitHub Container Registry (GHCR).

Las imágenes se publican utilizando etiquetas asociadas a la rama, al commit y a versiones semánticas cuando corresponda.

## 13. Impacto económico

SwapShelf puede prolongar la vida útil de libros y juegos, reducir la necesidad de comprar productos nuevos y facilitar el acceso a artículos de segunda mano.

Desde el punto de vista técnico, el uso de servicios contenerizados y recursos cloud escalables permitirá adaptar la capacidad a la demanda. Los costes dependerán del proveedor, del consumo y de los recursos desplegados.

## 14. Referencias

- Mell, P. y Grance, T. (2011). [NIST SP 800-145: The NIST Definition of Cloud Computing](https://csrc.nist.gov/pubs/sp/800/145/final). National Institute of Standards and Technology (NIST).
- Liu, F. et al. (2011). [NIST SP 500-292: NIST Cloud Computing Reference Architecture](https://www.nist.gov/publications/nist-cloud-computing-reference-architecture). National Institute of Standards and Technology (NIST).

## 15. Estrategia de Git

La rama `main` contendrá la versión estable del proyecto. Las nuevas funcionalidades y correcciones se desarrollarán en ramas independientes con nombres descriptivos, por ejemplo:

- `feature/catalog-api`
- `feature/exchange-workflow`
- `fix/item-validation`
- `docs/readme-update`

Los cambios se integrarán en `main` mediante Pull Requests. Antes de integrar una modificación, se revisará el código y se comprobarán las pruebas correspondientes.

Se utilizarán commits semánticos para identificar el propósito de cada cambio:

- `feat:` nueva funcionalidad.
- `fix:` corrección de errores.
- `docs:` cambios en la documentación.
- `refactor:` reorganización del código sin cambiar su comportamiento.
- `test:` incorporación o modificación de pruebas.
- `ci:` cambios en la integración continua.

Las Issues de GitHub se utilizarán para registrar las historias de usuario y las tareas. Cada Pull Request deberá estar relacionado con la Issue correspondiente cuando sea aplicable.

## 16. Infraestructura Cloud e Infraestructura como Código

### 16.1. Arquitectura de despliegue en Azure

La arquitectura de SwapShelf ha evolucionado desde un entorno de desarrollo basado en contenedores hacia un despliegue en Microsoft Azure mediante infraestructura como servicio (IaaS).

La infraestructura utiliza una máquina virtual Ubuntu 22.04 LTS que ejecuta los microservicios mediante Docker Compose. Los servicios y sus respectivas bases de datos PostgreSQL se despliegan como contenedores independientes.

Los principales recursos desplegados son:

- Un Resource Group para agrupar los recursos de la aplicación.
- Una red virtual (VNet) para proporcionar conectividad.
- Dos subredes: una pública y otra privada.
- Una máquina virtual Linux para ejecutar la aplicación.
- Una dirección IP pública estática.
- Un Network Security Group (NSG) para controlar el tráfico de red.
- Un disco administrado para almacenar los datos persistentes de las bases de datos.

La infraestructura se despliega en la región `spaincentral` de Azure.

### 16.2. Infraestructura de red y seguridad

La red virtual `vnet-swapshelf` utiliza el rango de direcciones `10.0.0.0/16` y está dividida en dos subredes:

- **Subred pública (`snet-public`):** rango `10.0.1.0/24`. Aloja la interfaz de red de la máquina virtual.
- **Subred privada (`snet-private`):** rango `10.0.2.0/24`. Está preparada para alojar recursos que no necesiten exposición pública.

Se han configurado tablas de rutas para ambas subredes y un Network Security Group asociado a la subred pública.

Las reglas de entrada permiten únicamente el tráfico necesario para la administración y el acceso a las API:

| Servicio     | Puerto | Protocolo |
| ------------ | -----: | --------- |
| SSH          |     22 | TCP       |
| Catalog API  |   8001 | TCP       |
| Exchange API |   8002 | TCP       |

El acceso está restringido a la dirección IP pública autorizada mediante una máscara `/32`.

Las bases de datos PostgreSQL no tienen puertos publicados en la máquina virtual. Su comunicación se realiza mediante redes internas de Docker, reduciendo su exposición directa.

### 16.3. Cómputo y despliegue de microservicios

La aplicación se ejecuta en una máquina virtual Ubuntu 22.04 LTS Gen2 con el tamaño `Standard_B2s_v2`.

El despliegue utiliza Docker Engine y Docker Compose. Las imágenes de los microservicios se obtienen de GitHub Container Registry (GHCR):

- `ghcr.io/matheusazvs/swapshelf-catalog:latest`
- `ghcr.io/matheusazvs/swapshelf-exchange:latest`

Cada microservicio dispone de su propia instancia de PostgreSQL:

- Catalog Service y Catalog Database.
- Exchange Service y Exchange Database.

En total, se ejecutan cuatro contenedores Docker. Las bases de datos incorporan comprobaciones de salud (_health checks_) y los servicios dependen de que sus respectivas bases de datos estén disponibles antes de iniciarse.

Las API están accesibles mediante los siguientes endpoints:

- Catalog API: `http://68.221.140.149:8001/docs`
- Exchange API: `http://68.221.140.149:8002/docs`

Ambos servicios exponen su documentación interactiva mediante Swagger UI.

### 16.4. Almacenamiento y persistencia

Para garantizar la persistencia de los datos se ha creado un disco administrado de Azure (_Azure Managed Disk_) con las siguientes características:

- Nombre: `disk-swapshelf-data`.
- Capacidad: 32 GB.
- Tipo: Standard_LRS.
- Punto de montaje: `/srv/swapshelf-data`.

El disco está conectado a la máquina virtual y contiene los datos de las dos bases de datos PostgreSQL:

- `/srv/swapshelf-data/catalog`
- `/srv/swapshelf-data/exchange`

Docker Compose utiliza estos directorios como volúmenes persistentes para PostgreSQL.

De esta manera, los datos se almacenan en un disco independiente del sistema operativo de la máquina virtual.

### 16.5. Infraestructura como Código con Terraform

La infraestructura se define mediante Terraform utilizando una organización modular para facilitar su mantenimiento y reutilización.

La estructura principal del proyecto es:

terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── .terraform.lock.hcl
├── modules/
│ ├── network/
│ ├── compute/
│ └── storage/
└── bootstrap/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
└── .terraform.lock.hcl

Cada módulo tiene una responsabilidad específica:

- **network:** crea la red virtual, las subredes, las tablas de rutas y las reglas de seguridad.
- **compute:** configura la máquina virtual, su interfaz de red, la dirección IP pública y el proceso de inicialización.
- **storage:** crea el disco administrado destinado a los datos persistentes.

Los archivos principales de Terraform permiten separar la configuración del proveedor, las variables de entrada, los recursos y los valores de salida.

Los parámetros sensibles o específicos del entorno se mantienen fuera del repositorio mediante archivos `terraform.tfvars`, excluidos del control de versiones.

También se mantiene un directorio independiente `terraform/bootstrap/`, responsable de crear los recursos necesarios para alojar el estado remoto de Terraform.

### 16.6. Estado remoto y bloqueo

Terraform utiliza un backend remoto de Azure Blob Storage para almacenar el estado de la infraestructura.

La configuración utiliza:

- Resource Group: `rg-swapshelf-tfstate`.
- Storage Account: `stswapshelftfstate2026`.
- Container: `tfstate`.
- Archivo de estado: `swapshelf.tfstate`.

La autenticación del backend se realiza mediante Microsoft Entra ID, utilizando la opción `use_azuread_auth`.

Se ha asignado el rol `Storage Blob Data Contributor` para permitir las operaciones necesarias sobre el estado.

Azure Blob Storage proporciona mecanismos de bloqueo mediante leases, evitando modificaciones concurrentes del estado durante las operaciones de Terraform.

El estado del proceso de bootstrap se mantiene localmente, separado del estado principal de la infraestructura.

### 16.7. Automatización y configuración inicial

La configuración inicial de la máquina virtual se realiza mediante Cloud-init, integrado en Terraform.

Durante el arranque, el proceso automatiza las siguientes tareas:

- Instalación y configuración de Docker Engine.
- Instalación del complemento Docker Compose.
- Preparación y montaje del disco administrado.
- Creación de los directorios persistentes para PostgreSQL.
- Configuración de los permisos de acceso a los directorios.
- Generación aleatoria de las credenciales de las bases de datos.
- Creación del archivo `.env` con permisos restringidos.
- Descarga de las imágenes de los microservicios desde GHCR.
- Inicio de los contenedores mediante Docker Compose.

Este procedimiento permite desplegar la aplicación de forma automatizada sin tener que configurar manualmente cada componente de la máquina virtual.

### 16.8. Verificación del Reconciler Pattern

Se ha realizado una prueba práctica para verificar la capacidad de Terraform de detectar y corregir divergencias entre la infraestructura declarada y el estado real (_configuration drift_).

La prueba se desarrolló en cinco etapas:

1. **Estado inicial:** se ejecutó `terraform plan` y se confirmó que no existían diferencias entre la configuración y la infraestructura desplegada.
2. **Modificación manual:** se modificó directamente en Azure la regla de seguridad de Catalog API, cambiando su puerto de destino de `8001` a `8003`.
3. **Detección de la divergencia:** se ejecutó nuevamente `terraform plan`. Terraform identificó el cambio externo y mostró que el puerto debía volver a `8001`.
4. **Reconciliación:** se ejecutó `terraform apply`, que restauró el valor definido en los archivos de configuración.
5. **Verificación final:** se ejecutó un último `terraform plan`, que confirmó que la infraestructura volvía a coincidir con la configuración declarada.

Una vez finalizadas las pruebas, se ejecutó `terraform destroy`, que eliminó correctamente los 18 recursos administrados por la configuración principal. El backend remoto se mantuvo independiente para conservar el estado de Terraform.

El resultado demuestra el funcionamiento del Reconciler Pattern: Terraform identifica las diferencias entre el estado deseado y el estado real y permite restaurar la configuración declarativa.

Las evidencias de esta prueba se encuentran en la carpeta `evidence/hito3/`:

| Archivo                                                                               | Evidencia                                                          |
| ------------------------------------------------------------------------------------- | ------------------------------------------------------------------ |
| [01-terraform-initial-plan.png](evidence/hito3/01-terraform-initial-plan.png)         | Estado inicial sin diferencias                                     |
| [02-manual-drift-change.png](evidence/hito3/02-manual-drift-change.png)               | Modificación manual en Azure                                       |
| [03-terraform-drift-detected.png](evidence/hito3/03-terraform-drift-detected.png)     | Detección del drift por Terraform                                  |
| [04-terraform-drift-corrected.png](evidence/hito3/04-terraform-drift-corrected.png)   | Corrección mediante Terraform Apply                                |
| [05-terraform-final-plan.png](evidence/hito3/05-terraform-final-plan.png)             | Verificación final sin diferencias                                 |
| [06-terraform-destroy-complete.png](evidence/hito3/06-terraform-destroy-complete.png) | Eliminación correcta de los 18 recursos mediante Terraform Destroy |

### 16.9. Mantenimiento y gestión de la infraestructura

La infraestructura puede gestionarse mediante los comandos habituales de Terraform:

- `terraform init`: inicializa el proyecto y configura el backend.
- `terraform plan`: compara la configuración declarada con el estado de la infraestructura.
- `terraform apply`: crea o actualiza los recursos necesarios.
- `terraform destroy`: elimina los recursos administrados por la configuración principal.

El backend remoto se mantiene como infraestructura independiente para conservar el estado de Terraform y permitir futuras operaciones.

Tras finalizar las pruebas del Hito 3, se ejecutó `terraform destroy`, que eliminó correctamente los 18 recursos de la infraestructura principal. Se verificó que el grupo de recursos `rg-swapshelf-hito3` ya no existía, mientras que `rg-swapshelf-tfstate` permanecía disponible.

La eliminación de la infraestructura de la aplicación se realizó después de recopilar y conservar las evidencias del despliegue, las pruebas del Reconciler Pattern y la documentación correspondiente.

Los recursos del backend remoto de Azure pueden generar costes mientras permanezcan aprovisionados. Por ello, deberán revisarse y eliminarse cuando ya no sea necesario conservar el estado remoto de Terraform.
