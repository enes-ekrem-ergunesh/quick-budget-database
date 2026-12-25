-- ai_extraction on delete
-- ai_extraction on entry delete cascade. add 'processing' entry status

alter table ai_extraction
    drop constraint ai_extraction_entry_id_fk;

alter table ai_extraction
    add constraint ai_extraction_entry_id_fk
        foreign key (entry_id) references entry
            on delete cascade;

alter type entry_status add value 'processing'