# 🏨 Grand Reserva — Hotel Room Reservation Management System

## File Structure
```
hotel-system/
├── index.html              ← Login page
├── register.html           ← Guest registration
├── css/
│   └── style.css           ← All styles (dark luxury theme)
├── js/
│   └── app.js              ← Shared utilities & sample data
├── pages/
│   ├── guest-dashboard.html  ← Guest portal (browse, reserve, cancel)
│   └── admin-dashboard.html  ← Admin panel (manage rooms, approve, payments)
└── db/
    └── hotel_db.sql          ← MySQL schema + sample data
```

---

## 🗄️ Database Setup (XAMPP)

1. Start **Apache** and **MySQL** in XAMPP Control Panel.
2. Open **phpMyAdmin**: http://localhost/phpmyadmin
3. Click **Import** → choose `db/hotel_db.sql` → click **Go**.
4. Done! Database `hotel_db` is created with all tables and sample data.

### Tables Created:
| Table          | Purpose                          |
|----------------|----------------------------------|
| `Guest`        | Registered guests                |
| `Admin`        | Admin accounts                   |
| `Room`         | Hotel room inventory             |
| `Reservation`  | Guest bookings                   |
| `Payment`      | Payment records                  |
| `Activity_Log` | System action log                |

---

## 🌐 Running the Frontend

**Option A — Directly in browser (Demo mode)**
> Open `index.html` in any browser. Uses in-memory JavaScript data (no PHP needed).
> Demo credentials are shown on the login page.

**Option B — Via XAMPP (Full stack)**
1. Copy the `hotel-system/` folder to `C:\xampp\htdocs\hotel-system\`
2. Open: http://localhost/hotel-system/
3. Connect `js/app.js` fetch calls to PHP backend files (see below).

---

## 🔧 Connecting to MySQL (Production)

Replace the in-memory `DB` object in `js/app.js` with `fetch()` calls to PHP files.

**Example: Login (index.html)**
```javascript
// Replace handleLogin() to call PHP:
const res  = await fetch('../api/login.php', {
  method: 'POST',
  headers: {'Content-Type':'application/json'},
  body: JSON.stringify({ email, password, role })
});
const data = await res.json();
if (data.success) {
  sessionStorage.setItem('user', JSON.stringify(data.user));
  window.location.href = data.user.role === 'admin'
    ? 'pages/admin-dashboard.html'
    : 'pages/guest-dashboard.html';
}
```

**Example PHP (api/login.php)**
```php
<?php
header('Content-Type: application/json');
$conn = new mysqli('localhost','root','','hotel_db');
$data = json_decode(file_get_contents('php://input'), true);
$role = $data['role'] === 'admin' ? 'Admin' : 'Guest';
$table = $role;
$stmt = $conn->prepare("SELECT * FROM $table WHERE email=? AND password=?");
$stmt->bind_param('ss', $data['email'], $data['password']);
$stmt->execute();
$result = $stmt->get_result()->fetch_assoc();
echo json_encode($result
  ? ['success'=>true,  'user'=>['id'=>$result['guest_id']??$result['admin_id'], 'name'=>$result['full_name'], 'role'=>strtolower($role)]]
  : ['success'=>false, 'message'=>'Invalid credentials']
);
?>
```

---

## 👤 Demo Credentials

| Role  | Email              | Password  |
|-------|--------------------|-----------|
| Admin | admin@hotel.com    | admin123  |
| Guest | juan@email.com     | guest123  |

---

## ✨ Features

### Guest Portal
- Register / Login
- Browse available rooms (filter by type)
- Reserve a room with date picker & price estimate
- View reservation history with status
- Cancel pending reservations
- View payment history

### Admin Panel
- Dashboard with stats (rooms, reservations, revenue)
- Approve or reject reservations
- Add / edit / toggle room availability
- View all guests
- View payment records
- Activity log history

---

## 📌 Notes
- **Passwords**: In production, use PHP `password_hash()` / `password_verify()` — never store plain text.
- **Session**: Replace `sessionStorage` with PHP `$_SESSION` for real authentication.
- **XAMPP default**: MySQL root has no password. Set one in phpMyAdmin for security.
