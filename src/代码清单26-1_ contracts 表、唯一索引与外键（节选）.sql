CREATE TABLE IF NOT EXISTS "contracts" (
  "id" text PRIMARY KEY NOT NULL,
  "contract_code" text NOT NULL,
  "client_unit" text NOT NULL,
  "project_name" text NOT NULL,
  "project_location" text,
  "construction_unit" text NOT NULL,
  "inspection_specialty_code" text,
  "building_unit" text,
  "supervisor_unit" text,
  "inspection_person" text,
  "inspection_phone" text,
  "witness_unit" text NOT NULL,
  "witness" text NOT NULL,
  "witness_phone" text,
  "contact_person" text,
  "contact_phone" text,
  "entrusted_date" text,
  "status" text DEFAULT 'active' NOT NULL,
  "created_at" text DEFAULT '' NOT NULL,
  "updated_at" text DEFAULT '' NOT NULL,
  "tenant_id" text DEFAULT '' NOT NULL
);
-- ...（其余建表语句略）...
DO $$ BEGIN
 ALTER TABLE "contracts" ADD CONSTRAINT "contracts_specialty_fk" FOREIGN KEY ("inspection_specialty_code") REFERENCES "public"."inspection_specialties"("code") ON DELETE set null ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
-- ...
CREATE INDEX IF NOT EXISTS "idx_contracts_tenant" ON "contracts" USING btree ("tenant_id");--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS "idx_contracts_tenant_code" ON "contracts" USING btree ("tenant_id","contract_code");--> statement-breakpoint