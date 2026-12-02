import { Image } from 'expo-image';
import { router, useFocusEffect } from 'expo-router';
import { SymbolView } from 'expo-symbols';
import { useCallback, useState } from 'react';
import { Alert, Pressable, ScrollView, Share, StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Brand, Copy } from '@/constants/brand';
import { useTabBarInset } from '@/hooks/use-tab-bar-inset';
import { clearSession, getSession, updateSession, useSession } from '@/session/session';

import { fetchProfile } from '../api';

const MENU = [
  { label: 'My Orders', href: '/orders/all-orders', locked: true },
  { label: 'My Address', href: '/address/address-list', locked: true },
  { label: 'Edit Profile', href: '/profile/edit-profile', locked: true },
  { label: 'My Wallet', href: '/wallet/wallet', locked: true },
  { label: 'Favourites', href: '/catalog/favourites', locked: true },
  { label: 'Notifyme List', href: '/catalog/notify-products', locked: true },
  { label: 'Refer with friends', href: 'refer', locked: true },
  { label: 'Contact Us', href: '/profile/contact-us', locked: false },
  { label: 'Terms of Use', href: '/support/terms', locked: false },
  { label: "FAQ's", href: '/support/faq', locked: false },
] as const;

export default function ProfileView() {
  const insets = useSafeAreaInsets();
  const tabBarInset = useTabBarInset();
  const session = useSession();
  const [message, setMessage] = useState('');

  useFocusEffect(
    useCallback(() => {
      if (!session.isLoggedIn || !session.userId) {
        return;
      }
      let active = true;
      fetchProfile(session.userId)
        .then((response) => {
          if (!active || !response.data) {
            return;
          }
          const data = response.data;
          const current = getSession();
          const guest = current.isGuest && String(data.is_verified ?? '1') === '0';
          updateSession({
            name: guest ? 'Guest' : data.name || current.name,
            phone: data.user_phone || current.phone,
            email: data.email || current.email,
            image: data.user_image || current.image,
            countryCode: data.country_code || current.countryCode,
          });
        })
        .catch((error: unknown) => {
          if (active) {
            setMessage(error instanceof Error ? error.message : 'Could not load profile.');
          }
        });
      return () => {
        active = false;
      };
    }, [session.isLoggedIn, session.userId]),
  );

  const openRow = (href: string) => {
    if (href === 'refer') {
      if (!session.isLoggedIn || session.isGuest) {
        Alert.alert('Refer with friends', Copy.guestShare);
        return;
      }
      Share.share({ message: 'Shop fresh groceries on QuicKart. https://www.quickart.ae/quickart-2/' }).catch(() => undefined);
      return;
    }
    const item = MENU.find((entry) => entry.href === href);
    if (item?.locked && !session.isLoggedIn) {
      router.push('/auth/onboard');
      return;
    }
    router.push(href as '/profile/contact-us');
  };

  const logout = () => {
    Alert.alert('Logout', 'Are you sure you want to logout?', [
      { text: 'Cancel', style: 'cancel' },
      {
        text: 'Logout',
        style: 'destructive',
        onPress: () => {
          clearSession();
          router.replace('/auth/onboard');
        },
      },
    ]);
  };

  return (
    <ScrollView
      style={styles.screen}
      contentContainerStyle={{ paddingTop: insets.top + 12, paddingBottom: tabBarInset + 24 }}>
      <ThemedText style={styles.title}>Profile</ThemedText>
      {session.isLoggedIn ? (
        <View style={styles.card}>
          {session.image ? (
            <Image source={{ uri: session.image }} style={styles.avatar} contentFit="cover" />
          ) : (
            <View style={styles.avatarFallback}>
              <ThemedText style={styles.avatarLetter}>{(session.name || 'G').slice(0, 1)}</ThemedText>
            </View>
          )}
          <View style={styles.identity}>
            <ThemedText style={styles.name}>{session.name || 'Guest'}</ThemedText>
            <ThemedText style={styles.phone}>
              {session.phone ? `+${session.countryCode} ${session.phone}` : 'Phone not added'}
            </ThemedText>
            {session.email ? <ThemedText style={styles.phone}>{session.email}</ThemedText> : null}
          </View>
        </View>
      ) : (
        <View style={styles.card}>
          <View style={styles.identity}>
            <ThemedText style={styles.name}>Welcome to QuicKart</ThemedText>
            <ThemedText style={styles.phone}>Sign in to see orders, addresses, and your wallet.</ThemedText>
          </View>
          <Pressable style={styles.login} onPress={() => router.push('/auth/onboard')}>
            <ThemedText style={styles.loginLabel}>Sign Up / Login</ThemedText>
          </Pressable>
        </View>
      )}
      {message ? <ThemedText style={styles.error}>{message}</ThemedText> : null}
      <View style={styles.menu}>
        {MENU.map((item) => (
          <Pressable key={item.label} style={styles.row} onPress={() => openRow(item.href)}>
            <ThemedText style={styles.rowLabel}>{item.label}</ThemedText>
            <SymbolView name={{ ios: 'chevron.right', android: 'chevron_right', web: 'chevron_right' }} tintColor={Brand.gray} size={18} />
          </Pressable>
        ))}
      </View>
      {session.isLoggedIn ? (
        <Pressable style={styles.logout} onPress={logout}>
          <ThemedText style={styles.logoutLabel}>Logout</ThemedText>
        </Pressable>
      ) : null}
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: Brand.white,
  },
  title: {
    color: Brand.black,
    fontSize: 20,
    lineHeight: 26,
    fontWeight: '600',
    paddingHorizontal: 16,
    marginBottom: 12,
  },
  card: {
    marginHorizontal: 16,
    padding: 16,
    borderRadius: 14,
    backgroundColor: Brand.field,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  avatar: {
    width: 56,
    height: 56,
    borderRadius: 28,
  },
  avatarFallback: {
    width: 56,
    height: 56,
    borderRadius: 28,
    backgroundColor: Brand.indigo,
    alignItems: 'center',
    justifyContent: 'center',
  },
  avatarLetter: {
    color: Brand.white,
    fontSize: 22,
    fontWeight: '700',
  },
  identity: {
    flex: 1,
    gap: 2,
  },
  name: {
    color: Brand.black,
    fontSize: 16,
    lineHeight: 22,
    fontWeight: '700',
  },
  phone: {
    color: Brand.gray,
    fontSize: 13,
    lineHeight: 18,
  },
  login: {
    backgroundColor: Brand.indigo,
    borderRadius: 8,
    paddingHorizontal: 12,
    paddingVertical: 8,
  },
  loginLabel: {
    color: Brand.white,
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '700',
  },
  error: {
    color: Brand.red,
    paddingHorizontal: 16,
    paddingTop: 8,
    fontSize: 13,
  },
  menu: {
    marginTop: 16,
  },
  row: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 16,
    paddingVertical: 16,
    borderBottomWidth: StyleSheet.hairlineWidth,
    borderBottomColor: Brand.border,
  },
  rowLabel: {
    color: Brand.black,
    fontSize: 15,
    lineHeight: 20,
    fontWeight: '600',
  },
  logout: {
    marginTop: 20,
    marginHorizontal: 16,
    height: 48,
    borderRadius: 10,
    borderWidth: 1,
    borderColor: Brand.red,
    alignItems: 'center',
    justifyContent: 'center',
  },
  logoutLabel: {
    color: Brand.red,
    fontSize: 16,
    fontWeight: '700',
  },
});
