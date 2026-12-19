// Zugangsdaten für die Online-Datenbank (Supabase).
//
// Leer lassen: Die App speichert nur im Browser des jeweiligen Geräts.
// Ausgefüllt: Lehrkraft und Kinder melden sich an, und der Lernstand ist auf allen Geräten gleich.
//
// Eintragen (Supabase-Dashboard > Project Settings > API bzw. "API Keys"):
//   supabaseUrl: die "Project URL", z. B. "https://abcdefgh.supabase.co"
//   supabaseKey: der öffentliche Schlüssel ("publishable" bzw. "anon public")
//
// NIEMALS den geheimen Schlüssel ("secret" bzw. "service_role") hier eintragen!
window.FLOETE_CONFIG = {
  supabaseUrl: "",
  supabaseKey: ""
};
