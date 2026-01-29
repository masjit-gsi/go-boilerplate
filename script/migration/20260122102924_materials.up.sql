CREATE TABLE IF NOT EXISTS public.materials
(
    id character varying(36) COLLATE pg_catalog."default" NOT NULL,
    title character varying(36) COLLATE pg_catalog."default" NOT NULL,
    content_text text COLLATE pg_catalog."default",
    order_no integer NOT NULL,
    is_visible boolean DEFAULT false,
    created_at timestamp without time zone,
    created_by character varying(36) COLLATE pg_catalog."default" NOT NULL,
    updated_at timestamp without time zone,
    updated_by character varying(63) COLLATE pg_catalog."default" NOT NULL,
    deleted_at timestamp without time zone,
    is_deleted boolean DEFAULT false,
    course_id character varying(36) COLLATE pg_catalog."default" NOT NULL,
    meeting_id character varying(36) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT materials_pkey PRIMARY KEY (id),
    CONSTRAINT material_course_id_fkey FOREIGN KEY (course_id)
        REFERENCES public.course (id),
    CONSTRAINT material_meeting_id_fkey FOREIGN KEY (meeting_id)
        REFERENCES public.meetings (id)
)