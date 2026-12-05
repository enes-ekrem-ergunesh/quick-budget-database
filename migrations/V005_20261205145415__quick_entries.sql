-- quick_entries
-- Add tables and types for quick entry feature

create type ai_extraction_type as enum ('audio', 'text');

alter type ai_extraction_type owner to qbudget;

create type entry_status as enum ('transcribing', 'extracting', 'needs_review', 'failed', 'completed');

alter type entry_status owner to qbudget;

alter table entry
    drop column currency;

alter table entry
    add status entry_status;

create table ai_extraction
(
    id           uuid                                               not null
        constraint ai_extraction_pk
            primary key,
    entry_id     uuid                                               not null
        constraint ai_extraction_entry_id_fk
            references entry,
    type         ai_extraction_type                                 not null,
    audio_file   text,
    transcript   text,
    extract      json,
    created_at   timestamp with time zone default CURRENT_TIMESTAMP not null,
    extracted_at timestamp with time zone
);

alter table ai_extraction
    owner to qbudget;

