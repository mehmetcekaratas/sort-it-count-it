// Supabase > Project Settings > API
const SUPABASE_URL = "https://suynzrxqsbwhyamuxkao.supabase.co/rest/v1/";
const SUPABASE_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN1eW56cnhxc2J3aHlhbXV4a2FvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTc5MTc2MDEsImV4cCI6MjExMzQ5MzYwMX0.x4q8ITkFrr_gZwCucH1QV1ZufVhG1jrd0wGBO3QawFU"; // never use the service_role key
const db = supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
const TYPES = [["paper","Paper & Cardboard","📦","#2f7de1"],["plastic","Plastic","🧴","#f5b700"],["glass","Glass","🫙","#14a37f"],["metal","Metal","🥫","#8a97ab"],["other","Other Recyclables","♻️","#8e5bd9"],["none","We Haven’t Started Yet","🌱","#e8663d"]];
const $ = s => document.querySelector(s);
