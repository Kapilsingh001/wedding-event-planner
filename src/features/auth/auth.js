// Same rule as src/services/api.js: one place for the API address.
// Locally it is JSON Server on port 3001; in a deployment (Vercel,
// PreviewPort previews) VITE_API_URL points at the real API instead.
export const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:3001';

export function getUser() {
  try {
    return JSON.parse(localStorage.getItem('user'));
  } catch {
    return null;
  }
}

export function saveUser(user) {
  const { password, ...safeUser } = user;
  localStorage.setItem('user', JSON.stringify(safeUser));
}

export function logout() {
  localStorage.removeItem('user');
}

export function isLoggedIn() {
  return getUser() !== null;
}
