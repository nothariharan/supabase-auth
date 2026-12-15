/* auth_migration: 20261215120000 */
ALTER TABLE {{ index .Options "Namespace" }}.sessions
  ADD COLUMN IF NOT EXISTS last_activity_at timestamptz NOT NULL;
