-- Rebrand existing institution settings without carrying over the previous college's contact details.
ALTER TABLE "InstitutionSetting"
  ALTER COLUMN "institutionName" SET DEFAULT 'Bharat Institute of Technology',
  ALTER COLUMN "institutionCode" SET DEFAULT 'BIT';

UPDATE "InstitutionSetting"
SET
  "institutionName" = 'Bharat Institute of Technology',
  "institutionCode" = 'BIT',
  "address" = NULL,
  "contactEmail" = NULL,
  "contactPhone" = NULL,
  "updatedAt" = CURRENT_TIMESTAMP
WHERE
  "institutionName" = 'Shri Ram Group of Colleges'
  OR "institutionCode" = 'SRGC';
