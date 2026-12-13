# Max Agro Controladoria

## Publicar
1. Firebase: crie o projeto, ative **Authentication > E-mail/senha** e **Firestore** (região São Paulo).
2. Em Authentication > Users, crie **primeiro** os administradores: agrosafra7@gmail.com e menezesapptec@gmail.com.
3. Em Firestore > Regras, cole o conteúdo de `firestore.rules` e publique.
4. Em Configurações do projeto > Seus apps > Web, copie a configuração e cole no `FIREBASE_CONFIG` (início do script no `index.html`).
5. GitHub: suba `index.html`, `sw.js`, `manifest.json`, `icon.svg`. Vercel: importe o repositório.
6. Vercel: copie o domínio e adicione em Authentication > Settings > Authorized domains.

Sem a configuração do Firebase o sistema abre em **modo teste** (dados só no aparelho, sem login).

## Uso offline
Abra o sistema com internet pelo menos uma vez em cada aparelho. Depois ele lança sem sinal e sincroniza sozinho.
Criar usuários precisa de internet.
