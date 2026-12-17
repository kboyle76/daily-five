// Daily Five settings. Fill these in, then commit.
window.DAILY_FIVE = {
  // Supabase > Project Settings > API: "Project URL" and the "anon public" (or publishable) key.
  // The anon key is meant to be public; the database rules in supabase.sql protect the data.
  supabaseUrl: "https://klifliasfmaubwnicuye.supabase.co",
  supabaseAnonKey: "sb_publishable_FMq4jbbk0Aqi3XCqo-kCtg_TCqhx09m",
  // SHA-256 of the family passcode (lowercase, trimmed). Leave "" for no passcode screen.
  // Make one with: printf '%s' 'yourpasscode' | shasum -a 256
  passcodeHash: "d4fba09b856cc0aa0f2b643f7d9ca20d309dc89b5e562f1229809c51f1e20dcc"
};
