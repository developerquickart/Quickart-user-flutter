import { useEffect, useState } from 'react';
import { Platform } from 'react-native';

export type Session = {
  isLoggedIn: boolean;
  isGuest: boolean;
  userId: string;
  name: string;
  email: string;
  phone: string;
  countryCode: string;
  dialCode: string;
  image: string;
};

const emptySession: Session = {
  isLoggedIn: false,
  isGuest: false,
  userId: '',
  name: '',
  email: '',
  phone: '',
  countryCode: '971',
  dialCode: 'AE',
  image: '',
};

const SESSION_KEY = 'quickart.session';
const DEVICE_KEY = 'quickart.device';

function readStoredSession(): Session {
  if (Platform.OS !== 'web' || typeof localStorage === 'undefined') {
    return emptySession;
  }
  try {
    const raw = localStorage.getItem(SESSION_KEY);
    if (!raw) {
      return emptySession;
    }
    return { ...emptySession, ...(JSON.parse(raw) as Partial<Session>) };
  } catch {
    return emptySession;
  }
}

let current = readStoredSession();
const listeners = new Set<() => void>();

function persist() {
  if (Platform.OS === 'web' && typeof localStorage !== 'undefined') {
    localStorage.setItem(SESSION_KEY, JSON.stringify(current));
  }
  listeners.forEach((listener) => listener());
}

export function getSession() {
  return current;
}

export function updateSession(patch: Partial<Session>) {
  current = { ...current, ...patch };
  persist();
}

export function clearSession() {
  current = { ...emptySession };
  if (Platform.OS === 'web' && typeof localStorage !== 'undefined') {
    localStorage.removeItem(SESSION_KEY);
  }
  listeners.forEach((listener) => listener());
}

export function useSession() {
  const [session, setSession] = useState(current);

  useEffect(() => {
    const listener = () => setSession(current);
    listeners.add(listener);
    return () => {
      listeners.delete(listener);
    };
  }, []);

  return session;
}

let deviceId = '';

export function getDeviceId() {
  if (deviceId) {
    return deviceId;
  }
  if (Platform.OS === 'web' && typeof localStorage !== 'undefined') {
    const stored = localStorage.getItem(DEVICE_KEY);
    if (stored) {
      deviceId = stored;
      return deviceId;
    }
  }
  deviceId = `qk-${Math.random().toString(36).slice(2)}${Date.now().toString(36)}`;
  if (Platform.OS === 'web' && typeof localStorage !== 'undefined') {
    localStorage.setItem(DEVICE_KEY, deviceId);
  }
  return deviceId;
}

export function getPlatform() {
  return Platform.OS === 'ios' ? 'ios' : 'android';
}
