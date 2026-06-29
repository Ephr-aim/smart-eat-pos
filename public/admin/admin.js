// Shared Admin Functions
let currentAdmin = null;
let currentUserRole = null;
let systemSettings = {};

const validAdminUsers = { "Super Admin": "1234", "Manager": "2222" };
const permissions = {
    admin: { dashboard: true, orders: true, menu: true, staff: true, roles: true, payments: true, voids: true, analytics: true, audit: true, discounts: true, tax: true, settings: true, backup: true },
    manager: { dashboard: true, orders: true, menu: true, staff: true, roles: false, payments: true, voids: true, analytics: true, audit: true, discounts: true, tax: true, settings: false, backup: false }
};
const roleDisplayNames = { admin: "Super Admin", manager: "Manager" };

async function fetchAPI(endpoint) {
    try {
        const r = await fetch(endpoint);
        return await r.json();
    } catch(e) { return []; }
}

async function postAPI(endpoint, data) {
    try {
        await fetch(endpoint, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data) });
        return true;
    } catch(e) { return false; }
}

async function putAPI(endpoint, data) {
    try {
        await fetch(endpoint, { method: 'PUT', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data) });
        return true;
    } catch(e) { return false; }
}

async function deleteAPI(endpoint) {
    try {
        await fetch(endpoint, { method: 'DELETE' });
        return true;
    } catch(e) { return false; }
}

async function addAuditLog(action, details) {
    console.log("addAuditLog called - User:", window.currentAdmin, "Role:", window.currentUserRole);
    const log = { user_name: window.currentAdmin || localStorage.getItem("admin_name"), user_role: window.currentUserRole || localStorage.getItem("admin_role"), action: action, details: details, ip_address: "local" };
    await postAPI('/api/audit-logs', log);
}

function showNotification(msg) {
    const n = document.getElementById('notification');
    if (n) {
        n.innerHTML = `<div class="notification">${msg}</div>`;
        setTimeout(() => n.innerHTML = '', 3000);
    } else {
        alert(msg);
    }
}

function closeModal(id) {
    const modal = document.getElementById(id);
    if (modal) modal.style.display = 'none';
}

function checkAuth() {
    if (!localStorage.getItem('admin_logged_in')) {
        window.location.href = '/admin/login.html';
    }
    currentAdmin = localStorage.getItem('admin_name');
    currentUserRole = localStorage.getItem('admin_role');
}

function logout() {
    addAuditLog("Logout", "User logged out");
    localStorage.removeItem('admin_logged_in');
    localStorage.removeItem('admin_name');
    localStorage.removeItem('admin_role');
    window.location.href = '/admin/login.html';
}

async function loadSystemSettings() {
    const s = await fetchAPI('/api/settings');
    if (s) systemSettings = s;
    const titleEl = document.getElementById('restaurantName');
    if (titleEl) titleEl.innerHTML = `🍕 ${systemSettings.restaurant_name || 'Smart Eat POS'}`;
    return systemSettings;
}

// Ensure currentAdmin is set from localStorage
if (!window.currentAdmin) {
    console.log("Setting currentAdmin from localStorage:", localStorage.getItem("admin_name"));
    window.currentAdmin = localStorage.getItem("admin_name");
    window.currentUserRole = localStorage.getItem("admin_role");
}
