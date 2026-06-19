CREATE TABLE oauth2_registered_client
(
    id                            varchar(100)                 NOT NULL,
    client_id                     varchar(100)                 NOT NULL,
    client_id_issued_at           timestamp with time zone     DEFAULT CURRENT_TIMESTAMP NOT NULL,
    client_secret                 varchar(200)  DEFAULT NULL,
    client_secret_expires_at      timestamp with time zone    DEFAULT NULL,
    client_name                   varchar(200)                NOT NULL,
    client_authentication_methods varchar(1000)               NOT NULL,
    authorization_grant_types     varchar(1000)               NOT NULL,
    redirect_uris                 varchar(1000) DEFAULT NULL,
    post_logout_redirect_uris     varchar(1000) DEFAULT NULL,
    scopes                        varchar(1000)               NOT NULL,
    client_settings               varchar(2000)               NOT NULL,
    token_settings                varchar(2000)               NOT NULL,
    PRIMARY KEY (id)
);

create unique index oauth2_registered_client_client_id_idx on oauth2_registered_client(client_id);
