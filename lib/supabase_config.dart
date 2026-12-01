// Public keys only (safe to ship in the app). Never put the service_role key here.
const supabaseUrl = 'https://dicmyzhzkkypejzwephg.supabase.co';
const supabasePublishableKey = 'sb_publishable_f4Uid6sY_lXQfauoKibxVw_zn1ReiFL';
const authRedirect = 'ltd.bulu.kulampo://login-callback';

/// Turn on once an SMS provider is set up in Supabase (Auth → Providers → Phone).
const requirePhoneVerificationForArtists = false;
