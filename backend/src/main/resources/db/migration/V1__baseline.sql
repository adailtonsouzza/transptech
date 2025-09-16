CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE tenant (
                        id UUID PRIMARY KEY,
                        nome TEXT NOT NULL,
                        cidade TEXT,
                        uf CHAR(2),
                        plano TEXT,
                        status TEXT NOT NULL DEFAULT 'ATIVO',
                        created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE app_user (
                          id UUID PRIMARY KEY,
                          tenant_id UUID NOT NULL REFERENCES tenant(id),
                          nome TEXT NOT NULL,
                          email TEXT NOT NULL,
                          senha_hash TEXT NOT NULL,
                          roles TEXT NOT NULL,
                          status TEXT NOT NULL DEFAULT 'ATIVO',
                          created_at TIMESTAMPTZ DEFAULT now(),
                          updated_at TIMESTAMPTZ
);
CREATE UNIQUE INDEX uq_user_email_tenant ON app_user(tenant_id, email);
