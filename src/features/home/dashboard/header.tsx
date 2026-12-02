import { Image } from 'expo-image';
import { useFonts } from 'expo-font';
import { router } from 'expo-router';
import { SymbolView } from 'expo-symbols';
import { useEffect, useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { useSession } from '@/session/session';

const SEARCH_HINTS = [
  'Farm Fresh Dairy',
  'Fresh Fruits & Vegetables',
  'Fresh Poultry',
  'Fresh Meat',
  'Fresh Curd',
];

const WALLET_AMOUNT = '0.00';
const ADDRESS = 'Select address';

function freshnessSlot(now = new Date()) {
  const currentHour = now.getHours();
  if (currentHour >= 0 && currentHour < 11) {
    return '4 PM - 7 PM';
  }
  if (currentHour >= 11 && currentHour < 17) {
    return '6 AM - 10 AM';
  }
  return '2 PM - 4 PM';
}

function WalletIcon({ color }: { color: string }) {
  const [loaded] = useFonts({
    WalletIcon: require('@/assets/fonts/WalletIcon.ttf'),
  });

  if (!loaded) {
    return <View style={styles.walletSlot} />;
  }

  return (
    <Text style={[styles.walletGlyph, { color }]}>{String.fromCharCode(0xe800)}</Text>
  );
}

export function DashboardHeader({ textColor, iconColor }: { textColor: string; iconColor: string }) {
  const insets = useSafeAreaInsets();
  const session = useSession();
  const [hintIndex, setHintIndex] = useState(0);
  const slot = freshnessSlot();
  const firstName = (session.name || 'Guest').split(' ')[0];

  useEffect(() => {
    const timer = setInterval(() => {
      setHintIndex((current) => (current + 1) % SEARCH_HINTS.length);
    }, 5000);
    return () => clearInterval(timer);
  }, []);

  return (
    <View style={styles.wrap}>
      <View style={[styles.topRow, { paddingTop: insets.top + 5 }]}>
        <View style={styles.identity}>
          <Image
            source={require('@/assets/expo.icon/Assets/app-icon.png')}
            style={styles.appIcon}
            contentFit="cover"
          />
          <Text style={styles.greeting} numberOfLines={1}>
            <Text style={{ color: textColor, fontWeight: '300' }}>Hi, </Text>
            <Text style={{ color: textColor, fontWeight: '800' }}>{firstName}</Text>
          </Text>
        </View>
        <View style={styles.actions}>
          <Pressable style={styles.wallet} onPress={() => router.push('/wallet/wallet')}>
            <ThemedText style={[styles.walletValue, { color: textColor }]}>AED {WALLET_AMOUNT}</ThemedText>
            <WalletIcon color={iconColor} />
          </Pressable>
          <Pressable onPress={() => router.push('/support/notifications')} hitSlop={6}>
            <SymbolView
              name={{ ios: 'bell.fill', android: 'notifications', web: 'notifications' }}
              tintColor={iconColor}
              size={28}
            />
          </Pressable>
        </View>
      </View>

      <ThemedText style={[styles.freshness, { color: textColor }]}>Get Freshness by {slot}</ThemedText>

      <Pressable style={styles.addressRow} onPress={() => router.push('/address/address-list')}>
        <SymbolView
          name={{ ios: 'house.fill', android: 'home', web: 'home' }}
          tintColor={iconColor}
          size={16}
        />
        <ThemedText style={[styles.address, { color: textColor }]} numberOfLines={1}>
          {ADDRESS}
        </ThemedText>
        <SymbolView
          name={{ ios: 'chevron.down', android: 'expand_more', web: 'expand_more' }}
          tintColor={iconColor}
          size={14}
        />
      </Pressable>

      <Pressable style={styles.search} onPress={() => router.push('/catalog/search')}>
        <SymbolView
          name={{ ios: 'magnifyingglass', android: 'search', web: 'search' }}
          tintColor="#8E8E93"
          size={18}
        />
        <ThemedText style={styles.hint} numberOfLines={1}>
          Search for {SEARCH_HINTS[hintIndex]}
        </ThemedText>
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  wrap: {
    paddingHorizontal: 15,
    gap: 7,
  },
  topRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    gap: 5,
    margin: 0,
  },
  identity: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    minWidth: 0,
  },
  appIcon: {
    width: 36,
    height: 36,
    borderRadius: 10,
  },
  greeting: {
    flex: 1,
    margin: 0,
    padding: 0,
    fontSize: 16,
    lineHeight: 22,
  },
  actions: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    margin: 0,
  },
  wallet: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    margin: 0,
  },
  walletSlot: {
    width: 25,
    height: 25,
  },
  walletGlyph: {
    fontFamily: 'WalletIcon',
    fontSize: 25,
    lineHeight: 28,
  },
  walletValue: {
    margin: 0,
    padding: 0,
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '600',
  },
  freshness: {
    fontSize: 13,
    lineHeight: 18,
    fontWeight: '600',
  },
  addressRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  address: {
    flexShrink: 1,
    fontSize: 13,
    lineHeight: 18,
    fontWeight: '600',
  },
  search: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    backgroundColor: '#FFFFFF',
    borderRadius: 12,
    minHeight: 44,
    paddingHorizontal: 12,
  },
  hint: {
    flex: 1,
    color: '#8E8E93',
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '500',
  },
});
