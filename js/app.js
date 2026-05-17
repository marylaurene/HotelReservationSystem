/* ============================================================
   app.js — Shared utilities, navigation, session management
   ============================================================ */

// ---- Session ----
function getUser() {
  const raw = sessionStorage.getItem('user');
  return raw ? JSON.parse(raw) : null;
}

function requireAuth(role) {
  const user = getUser();
  if (!user) { window.location.href = '../index.html'; return null; }
  if (role && user.role !== role) { window.location.href = '../index.html'; return null; }
  return user;
}

function logout() {
  sessionStorage.clear();
  window.location.href = '../index.html';
}

// ---- Active nav ----
function setActiveNav(id) {
  document.querySelectorAll('.nav-item').forEach(el => el.classList.remove('active'));
  const el = document.getElementById(id);
  if (el) el.classList.add('active');
}

// ---- Page switching (single-page sections) ----
function showSection(id, navId) {
  document.querySelectorAll('.section').forEach(s => s.style.display = 'none');
  const sec = document.getElementById(id);
  if (sec) sec.style.display = 'block';
  setActiveNav(navId || id + '-nav');
  document.querySelector('.topbar-title').textContent =
    sec?.dataset.title || document.querySelector(`#${navId || id + '-nav'} .nav-label`)?.textContent || '';
}

// ---- Modal helpers ----
function openModal(id) {
  document.getElementById(id).classList.add('open');
}
function closeModal(id) {
  document.getElementById(id).classList.remove('open');
}

// ---- Sample data store (replace with PHP/MySQL in production) ----
const DB = {
  rooms: [
    { id:1, number:101, type:'Standard', price:1500, available:true },
    { id:2, number:102, type:'Standard', price:1500, available:true },
    { id:3, number:201, type:'Deluxe',   price:2500, available:true },
    { id:4, number:202, type:'Deluxe',   price:2500, available:false },
    { id:5, number:301, type:'Suite',    price:5000, available:true },
    { id:6, number:302, type:'Suite',    price:5000, available:true },
    { id:7, number:401, type:'Family',   price:3500, available:true },
    { id:8, number:402, type:'Family',   price:3500, available:false },
  ],
  reservations: [
    { id:1, guestId:1, guestName:'Juan dela Cruz', roomId:1, roomNumber:101, checkIn:'2026-05-20', checkOut:'2026-05-23', status:'Approved',  nights:3, total:4500 },
    { id:2, guestId:1, guestName:'Juan dela Cruz', roomId:3, roomNumber:201, checkIn:'2026-06-01', checkOut:'2026-06-03', status:'Pending',   nights:2, total:5000 },
  ],
  payments: [
    { id:1, reservationId:1, amount:4500, date:'2026-05-20' },
  ],
  logs: [
    { id:1, reservationId:1, action:'Reserved', date:'2026-05-17' },
    { id:2, reservationId:1, action:'Approved',  date:'2026-05-18' },
  ],
  guests: [
    { id:1, name:'Juan dela Cruz', email:'juan@email.com' }
  ],
  nextResId: 3,
};

// ---- Room type icons ----
const ROOM_ICONS = { Standard:'🛏️', Deluxe:'🛎️', Suite:'👑', Family:'👨‍👩‍👧' };

// ---- Format helpers ----
function formatDate(d) {
  if (!d) return '—';
  return new Date(d).toLocaleDateString('en-PH', { year:'numeric', month:'short', day:'numeric' });
}
function formatPHP(n) {
  return '₱' + Number(n).toLocaleString('en-PH', { minimumFractionDigits:2 });
}
function nightsBetween(a, b) {
  const ms = new Date(b) - new Date(a);
  return Math.max(1, Math.round(ms / 86400000));
}
function badgeHtml(status) {
  const cls = { Pending:'pending', Approved:'approved', Cancelled:'canceled',
                Available:'available', Unavailable:'unavailable' };
  return `<span class="badge badge-${cls[status]||'pending'}">${status}</span>`;
}
