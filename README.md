# Wishfold: Backend setup (website hi rahega, koi server nahi chalana)

Ye ek normal website hai (Vercel pe free host). Backend "serverless" hai, matlab aapko koi server manage nahi karna.

## Naya flow
1. User card banata hai, **Pay & Unlock** dabata hai. Server pe order banta hai (status `pending`) aur **Order ID `WF-XXXXXXXXXX`** milti hai.
2. User UPI se pay karke WhatsApp pe order + Order ID bhejta hai (screenshot ke saath).
3. Aap `yoursite.com/admin.html` kholo, PIN daalo, payment check karo, **Approve** dabao.
4. User ka page **apne aap unlock** ho jata hai (ya wo Order ID daal ke unlock kar leta hai). Clean card + video/PNG download + share link milta hai.
5. Chaho to admin page se "WhatsApp pe bhejo" se link seedha bhej do.

Bundle (₹89) me ek hi Order ID pe 2 cards ke 2 links bante hain.

## Setup (15 min)

### 1) Supabase (free database)
- supabase.com pe project banao.
- **SQL Editor** me `supabase.sql` ka poora code paste karke RUN karo.
- **Project Settings > API** se ye 2 cheezein copy karo: `Project URL` aur `service_role` key.
  (service_role key SECRET hai, kisi ko mat dikhana.)

### 2) Code ko GitHub pe daalo
Is folder me ye files honi chahiye:
```
index.html        (patch ki hui)
admin.html
api/_lib.js
api/order.js
api/admin.js
package.json
supabase.sql      (sirf reference)
```
### 3) Vercel pe deploy
- vercel.com > New Project > apni GitHub repo import karo.
- **Settings > Environment Variables** me ye 4 daalo (`.env.example` dekho):
  `SUPABASE_URL`, `SUPABASE_SERVICE_KEY`, `ADMIN_PIN`, `ADMIN_SECRET`
- Deploy dabao. Ho gaya.

`ADMIN_PIN` lamba rakho (8+ characters), kyunki admin page internet pe khula hai.

### 4) index.html patch karo (ek baar)
```
python tools/patch_frontend.py index.html
```
Ye aapki file ko backend se jodta hai aur `UNLOCK_KEY` page se hata deta hai. Backup `index.backup.html` me ban jata hai.

## Live karne se pehle
- `index.html` me `APP_CONFIG.PAYMENT.BANK` abhi placeholder hai ("Your Account Holder Name", "000000000000"). Asli details daalo ya Bank Transfer tab hata do.
- Testimonials/"14,800+ cards sent" jaise numbers abhi demo hain. Sach me orders aane se pehle inko hata do ya sahi karo, nahi to customers ke saath dhokha mana jayega.
- Local test: `npx vercel dev` (env variables ke saath).

## Security: kya protected hai aur kya nahi
- Protected: approve sirf admin PIN se hota hai (server pe check). Price server decide karta hai. Order ID guess karna practically impossible (32^10). Database browser se direct khula nahi hai.
- **Limitation:** card browser me hi render hota hai, to determined user preview ka screen-recording/screenshot le sakta hai (watermark ke saath). Isko poori tarah rokne ke liye server-side video render chahiye. ₹49-79 ke product ke liye ye normal risk hai.
