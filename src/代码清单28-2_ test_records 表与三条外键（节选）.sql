CREATE TABLE IF NOT EXISTS "test_records" (
  "id" text PRIMARY KEY NOT NULL,
  "sample_id" text NOT NULL,
  "parameter_code" text NOT NULL,
  "standard_code" text,
  "requirement_code" text,
  "requirement" text NOT NULL,
  "result" text NOT NULL,
  "verdict" text,
  "created_at" text DEFAULT '' NOT NULL,
  "updated_at" text DEFAULT '' NOT NULL,
  "tenant_id" text DEFAULT '' NOT NULL
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "test_records" ADD CONSTRAINT "test_records_sample_fk" FOREIGN KEY ("sample_id") REFERENCES "public"."samples"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "test_records" ADD CONSTRAINT "testrec_param_fk" FOREIGN KEY ("parameter_code") REFERENCES "public"."inspection_parameters"("code") ON DELETE restrict ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "test_records" ADD CONSTRAINT "testrec_standard_fk" FOREIGN KEY ("standard_code") REFERENCES "public"."inspection_standards"("code") ON DELETE set null ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;