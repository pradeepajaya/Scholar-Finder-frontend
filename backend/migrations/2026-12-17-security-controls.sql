-- Security controls (IS 4660 mini project, Group 15)
-- R1 / ISP-01: failed sign-in tracking, temporary lockout and reset-code attempts
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS locked_until TIMESTAMP;
ALTER TABLE auth.users ADD COLUMN IF NOT EXISTS reset_attempts INTEGER DEFAULT 0;

-- Reset codes were stored in plain text; clear any outstanding codes so only hashed codes exist
UPDATE auth.users SET reset_password_token = NULL, reset_password_expires = NULL
 WHERE reset_password_token IS NOT NULL;
