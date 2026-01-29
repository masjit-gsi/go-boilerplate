CREATE TABLE IF NOT EXISTS public.auth_user
(
    id character varying(36) COLLATE pg_catalog."default" NOT NULL,
    name character varying(255) COLLATE pg_catalog."default",
    username character varying(255) COLLATE pg_catalog."default" NOT NULL,
    email character varying(100) COLLATE pg_catalog."default" NOT NULL,
    password character varying(60) COLLATE pg_catalog."default" NOT NULL,
    role_id character varying(36) COLLATE pg_catalog."default" NOT NULL,
    section_id uuid NOT NULL,
    jabatan character varying(20) COLLATE pg_catalog."default",
    status character varying(1) COLLATE pg_catalog."default",
    foto character varying COLLATE pg_catalog."default",
    active boolean DEFAULT true,
    created_by uuid,
    created_at timestamp with time zone,
    updated_by uuid,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    is_deleted boolean DEFAULT false,

    CONSTRAINT auth_user_pkey PRIMARY KEY (id),
    CONSTRAINT auth_user_email_unique UNIQUE (email),
    CONSTRAINT auth_user_username_unique UNIQUE (username),
    CONSTRAINT auth_user_role_id_fkey FOREIGN KEY (role_id)
        REFERENCES public.auth_role (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT auth_user_section_id_fkey FOREIGN KEY (section_id)
        REFERENCES public.section (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)