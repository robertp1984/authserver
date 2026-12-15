# Basic Spring Boot Authorization Server

This project provides a very basic Spring Boot Authorization Server with few preconfigured users. These preconfigured users are meant to be used only for development purposes.

The details of the preconfigured users and clients can be found in the directory `src/main/resources/db/migration`.

## Running locally

```bash
mvn spring-boot:run
```

The server listens on `https://localhost:9000` and uses an in-memory H2 database by default.

## Running with Docker Compose

`compose.yaml` starts the server together with a PostgreSQL database:

```bash
mvn clean package
docker compose up --build
```

`build.sh` builds the jar and the Docker image, then pushes the image as `robertp22/authserver:0.0.1`.

## Deploying to Kubernetes with Helm

The Helm chart lives in `charts/authserver`. The CI workflow publishes it to `oci://ghcr.io/robertp1984/charts/authserver`.

Install from the local source:

```bash
helm install authserver charts/authserver
```

Or from the registry:

```bash
helm install authserver oci://ghcr.io/robertp1984/charts/authserver --version 0.0.1
```

After installation, `helm status authserver` prints how to reach the server and fetch a token.

### Values

| Key | Default | Description |
|-----|---------|-------------|
| `image.repository` | `robertp22/authserver` | Container image |
| `image.tag` | `0.0.1` | Image tag (falls back to the chart `appVersion`) |
| `service.type` | `ClusterIP` | Kubernetes Service type |
| `service.port` / `service.containerPort` | `9000` | Service and container port |
| `ingress.enabled` | `false` | Create an Ingress (`ingress.className` defaults to `nginx`) |
| `livenessProbe` / `readinessProbe` | `/actuator/health/{liveness,readiness}` over HTTPS | Health probes |
| `autoscaling.enabled` | `false` | Create a HorizontalPodAutoscaler |
| `env` | `[]` | Extra environment variables for the container |

See `charts/authserver/values.yaml` for the full list.

### Running behind an Ingress with TLS termination

When the Ingress terminates TLS, disable TLS in the application and switch the probes to HTTP:

```yaml
env:
  - name: SERVER_SSL_ENABLED
    value: "false"

livenessProbe:
  httpGet:
    path: /actuator/health/liveness
    port: http
    scheme: HTTP

readinessProbe:
  httpGet:
    path: /actuator/health/readiness
    port: http
    scheme: HTTP

ingress:
  enabled: true
  className: nginx
  hosts:
    - host: authserver.127.0.0.1.nip.io
      paths:
        - path: /
          pathType: Prefix
  tls:
    - secretName: ingress-tls
      hosts:
        - authserver.127.0.0.1.nip.io
```

## TLS Configuration

This server is configured to use TLS for secure HTTPS communication. A dummy TLS certificate is included for development purposes.

## Fetching the JWT token

### Using curl

```bash
curl -k -u oidc-client:test123 \
  -d grant_type=client_credentials \
  -d "scope=read write" \
  https://localhost:9000/oauth2/token
```

### Using Postman

1. On the Authorization tab choose Auth Type as OAuth2.0
2. On the right pane select:
   1. Token name = Token 1
   2. Grant type = Client Credentials
   3. Access Token URL = https://localhost:9000/oauth2/token
   4. Client ID = oidc-client
   5. Client Secret = test123   (only for development purposes)
   6. Scope = profile openid read write
   7. Client Authentication = Send as Basic Auth Header
3. Click Get New Access Token

**Note:** For development with untrusted certificates, you may need to disable SSL verification in Postman's settings (Settings → Certificates → Disable SSL certificate verification)
