# Kurulum
1. supabase.com > New project.
2. SQL Editor: setup.sql içeriğini yapıştırıp Run.
3. Authentication > Sign In / Providers: yeni kullanıcı kaydını (Allow new users to sign up) kapatın.
4. Authentication > Users > Add user: e-posta ve güçlü şifre (Auto Confirm açık).
5. SQL Editor'da (e-postayı değiştirin):
   insert into admins select id from auth.users where email='SIZIN@EPOSTA';
6. Project Settings > API: Project URL ve anon/publishable anahtarını config.js'e yazın.
7. İsterseniz okul logosunu logo.png adıyla bu klasöre koyun.
8. app.netlify.com/drop sayfasına klasörü sürükleyin.
9. site-adresi/admin.html: giriş, QR indirme. site-adresi/dashboard.html: TV ekranı.
10. Telefondan bir deneme yanıtı gönderin, sonra admin panelinden sıfırlayın.
