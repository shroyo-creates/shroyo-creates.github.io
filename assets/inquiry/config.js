// Inquiry box settings, used by index.html (to send) and inbox.html (to read).
// Copy both values from Supabase: Project Settings → API Keys / Data API.
//
// supabaseKey must be the PUBLISHABLE key (starts with sb_publishable_) or the
// legacy "anon public" key. Those are meant to be public: the database rules in
// supabase-setup.sql decide what they can do.
// NEVER put the secret / service_role key here: it bypasses every rule.
window.INQUIRY_CONFIG = {
  supabaseUrl: "",   // e.g. "https://abcdefghijkl.supabase.co"
  supabaseKey: "",   // e.g. "sb_publishable_..."
};
