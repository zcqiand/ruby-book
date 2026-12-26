CREATE TABLE IF NOT EXISTS "sample_receipts" (
  "id" text PRIMARY KEY NOT NULL,
  "contract_id" text NOT NULL,
  "commission_code" text NOT NULL,
  "commission_date" text NOT NULL,
  -- ...（委托登记、检测信息等 24 列从略）...
  "judgment_basis" jsonb,
  "testing_basis" jsonb,
  "test_parameters" jsonb,
  "flow_status" text DEFAULT 'receiving' NOT NULL,
  "flow_history" jsonb DEFAULT '[]'::jsonb NOT NULL,
  "last_submitted_by" text,
  -- ...（指派、报告与结论等 8 列从略）...
  "created_at" text DEFAULT '' NOT NULL,
  "updated_at" text DEFAULT '' NOT NULL,
  "tenant_id" text DEFAULT '' NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "samples" (
  "id" text PRIMARY KEY NOT NULL,
  "receipt_id" text NOT NULL,
  "sample_code" text NOT NULL,
  -- ...（样品属性等 15 列从略）...
  "ext" jsonb DEFAULT '{}'::jsonb NOT NULL,
  "remark" text,
  "created_at" text DEFAULT '' NOT NULL,
  "updated_at" text DEFAULT '' NOT NULL,
  "tenant_id" text DEFAULT '' NOT NULL
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "sample_receipts" ADD CONSTRAINT "sample_receipts_contract_fk" FOREIGN KEY ("contract_id") REFERENCES "public"."contracts"("id") ON DELETE restrict ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
-- ...
DO $$ BEGIN
 ALTER TABLE "samples" ADD CONSTRAINT "samples_receipt_fk" FOREIGN KEY ("receipt_id") REFERENCES "public"."sample_receipts"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
-- ...
CREATE UNIQUE INDEX IF NOT EXISTS "idx_receipts_tenant_commission" ON "sample_receipts" USING btree ("tenant_id","commission_code");--> statement-breakpoint