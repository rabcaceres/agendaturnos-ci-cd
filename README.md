# AgendaTurnos — Portal Web y Pipeline CI/CD

Portal web estático de información y solicitud de horas médicas servido mediante **Nginx** en contenedor **Docker**, con flujo automatizado de validación, pruebas y despliegue controlado en **GitHub Actions**.

---

## Estructura del Proyecto

```text
agendaturnos-ci-cd/
├── .github/
│   └── workflows/
│       └── ci-cd.yml          # Pipeline automatizado (Build, Test y Deploy simulado)
├── src/
│   ├── index.html             # Interfaz principal (especialidades, horarios, formulario y estado)
│   └── verificacion.html      # Ruta de verificación de disponibilidad del servicio
├── Dockerfile                 # Construcción de imagen basada en nginx:alpine
├── compose.yaml               # Orquestación local del servicio, red y healthcheck
└── README.md                  # Documentación técnica y guía de reproducción
```

---

## Requisitos Previos

* **Docker Desktop** (con soporte para Docker Compose v2).
* **Git** y acceso a terminal (Bash / PowerShell).
* **curl** o navegador web para verificar las rutas locales.

---

## Ejecución Local

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com
   cd agendaturnos-ci-cd
   ```

2. **Validar la configuración de Docker Compose:**
   ```bash
   docker compose config
   ```

3. **Construir la imagen y levantar el servicio en segundo plano:**
   ```bash
   docker compose up -d --build
   ```

4. **Verificar el estado del contenedor (`Up` / `healthy`):**
   ```bash
   docker compose ps
   ```

5. **Comprobar el funcionamiento del portal:**
   * Portal principal: `http://localhost:8080`
   * Ruta de verificación: `http://localhost:8080/verificacion.html`
   * Prueba por terminal:
     ```bash
     curl -i http://localhost:8080/verificacion.html
     ```

6. **Detener y limpiar el entorno local:**
   ```bash
   docker compose down --remove-orphans
   ```

---

## Monitoreo y Diagnóstico

* **Revisar registros de eventos y accesos HTTP:**
  ```bash
  docker logs agendaturnos-portal
  ```

* **Consultar consumo puntual de recursos (CPU, memoria, red, disco y PIDs):**
  ```bash
  docker stats --no-stream agendaturnos-portal
  ```

---

## Flujo CI/CD (GitHub Actions)

El archivo `.github/workflows/ci-cd.yml` automatiza tres etapas secuenciales ante eventos `push` y `pull_request` sobre la rama `main`:

1. **`build`:** Descarga el código (`checkout`), valida `compose.yaml` y construye la imagen Docker.
2. **`test`:** Depende de `build`. Levanta el contenedor en el puerto `8080` y comprueba mediante `curl` que `/` y `/verificacion.html` respondan `HTTP 200 OK` con el contenido esperado.
3. **`deploy`:** Depende de `build` y `test`, y se ejecuta **únicamente** en eventos `push` hacia `main` (se omite en Pull Requests). Despliega el servicio con Docker Compose en entorno simulado, verifica la disponibilidad en `:8080` y realiza una limpieza controlada.
