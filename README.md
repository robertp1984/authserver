# Basic Spring Boot Authorization Server

This project provides a very basic Spring Boot Authorization Server with few preconfigured users. These preconfigured users are meant to be used only for development purposes.

The details of the preconfigured users can be found in the directory src/main/resources/db/migration.

## TLS Configuration

This server is configured to use TLS for secure HTTPS communication. A dummy TLS certificate is included for development purposes.

## Fetching the JWT token using Postman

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
