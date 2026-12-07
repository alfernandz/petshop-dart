import "package:supabase/supabase.dart";


class DatabaseConfig {
  static const url = "https://jjfhjwlhjcrvcalvwoso.supabase.co";

  static const anonKey = "sb_publishable_dRJJ6npNa1bHyMyc9Wljqw_SpF0MlKR";

  static final client = SupabaseClient(url, anonKey);
  
}