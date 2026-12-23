// Inquiry box settings, used by index.html (to send) and inbox.html (to read).
// Copy both values from Supabase: Project Settings → API Keys / Data API.
//
// supabaseKey must be the PUBLISHABLE key (starts with sb_publishable_) or the
// legacy "anon public" key. Those are meant to be public: the database rules in
// supabase-setup.sql decide what they can do.
// NEVER put the secret / service_role key here: it bypasses every rule.
window.INQUIRY_CONFIG = {
  supabaseUrl: "https://jqspfszdhideqyenjhzp.supabase.co",
  supabaseKey: "sb_publishable_IVE_qwCfNtia_ng8FW_t9Q_YnII4mpc",
};
