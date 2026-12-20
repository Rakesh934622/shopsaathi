BEGIN;

--
-- Class Customer as table customer
--
CREATE TABLE "customer" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "nickname" text,
    "locality" text,
    "language" text NOT NULL DEFAULT 'te'::text,
    "promisedDate" timestamp without time zone,
    "promisedText" text,
    "optedOut" boolean NOT NULL DEFAULT false,
    "lastRemindedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "customer_shop_phone_idx" ON "customer" USING btree ("shopId", "phone");

--
-- Class Item as table item
--
CREATE TABLE "item" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "nameEn" text NOT NULL,
    "nameTe" text NOT NULL,
    "nameHi" text NOT NULL,
    "aliases" json NOT NULL,
    "baseUnit" text NOT NULL,
    "lowStockThresholdBase" bigint NOT NULL,
    "archived" boolean NOT NULL DEFAULT false,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "item_shop_idx" ON "item" USING btree ("shopId");

--
-- Class ItemPrice as table item_price
--
CREATE TABLE "item_price" (
    "id" bigserial PRIMARY KEY,
    "itemId" bigint NOT NULL,
    "sellPricePerUnitPaise" bigint NOT NULL,
    "costPricePerUnitPaise" bigint NOT NULL,
    "effectiveFrom" timestamp without time zone NOT NULL,
    "createdBy" text NOT NULL
);

-- Indexes
CREATE INDEX "item_price_effective_idx" ON "item_price" USING btree ("itemId", "effectiveFrom");

--
-- Class KhataEntry as table khata_entry
--
CREATE TABLE "khata_entry" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "customerId" bigint NOT NULL,
    "type" text NOT NULL,
    "amountPaise" bigint NOT NULL,
    "refSaleId" bigint,
    "reversedEntryId" bigint,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL,
    "clientOpId" text
);

-- Indexes
CREATE INDEX "khata_customer_idx" ON "khata_entry" USING btree ("customerId", "createdAt");
CREATE UNIQUE INDEX "khata_client_op_idx" ON "khata_entry" USING btree ("clientOpId");

--
-- Class MessageDraft as table message_draft
--
CREATE TABLE "message_draft" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "customerId" bigint,
    "supplierName" text,
    "kind" text NOT NULL,
    "text" text NOT NULL,
    "language" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "approvedAt" timestamp without time zone,
    "sentAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "message_draft_shop_idx" ON "message_draft" USING btree ("shopId", "status");

--
-- Class Sale as table sale
--
CREATE TABLE "sale" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "source" text NOT NULL,
    "customerId" bigint,
    "paymentMode" text NOT NULL,
    "totalPaise" bigint NOT NULL,
    "reversedBySaleId" bigint,
    "isReversal" boolean NOT NULL DEFAULT false,
    "clientOpId" text
);

-- Indexes
CREATE INDEX "sale_shop_created_idx" ON "sale" USING btree ("shopId", "createdAt");
CREATE UNIQUE INDEX "sale_client_op_idx" ON "sale" USING btree ("clientOpId");

--
-- Class SaleLine as table sale_line
--
CREATE TABLE "sale_line" (
    "id" bigserial PRIMARY KEY,
    "saleId" bigint NOT NULL,
    "itemId" bigint NOT NULL,
    "qtyBase" bigint NOT NULL,
    "unitPriceSnapshotPaise" bigint NOT NULL,
    "costPriceSnapshotPaise" bigint NOT NULL,
    "lineTotalPaise" bigint NOT NULL
);

-- Indexes
CREATE INDEX "sale_line_sale_idx" ON "sale_line" USING btree ("saleId");

--
-- Class Shop as table shop
--
CREATE TABLE "shop" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "ownerName" text NOT NULL,
    "language" text NOT NULL DEFAULT 'te'::text,
    "timezone" text NOT NULL DEFAULT 'Asia/Kolkata'::text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class StockMovement as table stock_movement
--
CREATE TABLE "stock_movement" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "itemId" bigint NOT NULL,
    "deltaBase" bigint NOT NULL,
    "reason" text NOT NULL,
    "refId" bigint,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "stock_movement_item_idx" ON "stock_movement" USING btree ("itemId", "createdAt");

--
-- Class SupplierBill as table supplier_bill
--
CREATE TABLE "supplier_bill" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "supplierName" text,
    "imageUrl" text NOT NULL,
    "ocrJson" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "confirmedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "supplier_bill_shop_idx" ON "supplier_bill" USING btree ("shopId", "createdAt");

--
-- Class SyncOp as table sync_op
--
CREATE TABLE "sync_op" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "clientOpId" text NOT NULL,
    "opType" text NOT NULL,
    "payloadJson" text NOT NULL,
    "appliedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "sync_op_client_id_idx" ON "sync_op" USING btree ("shopId", "clientOpId");

--
-- Class WhatsAppInbound as table whatsapp_inbound
--
CREATE TABLE "whatsapp_inbound" (
    "id" bigserial PRIMARY KEY,
    "shopId" bigint NOT NULL,
    "customerId" bigint,
    "fromPhone" text NOT NULL,
    "rawText" text NOT NULL,
    "parsedPromiseDate" timestamp without time zone,
    "intent" text NOT NULL,
    "confidence" double precision NOT NULL,
    "reviewed" boolean NOT NULL DEFAULT false,
    "receivedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "wa_inbound_shop_idx" ON "whatsapp_inbound" USING btree ("shopId", "receivedAt");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR shopsaathi
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('shopsaathi', '20261220001415440', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220001415440', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
