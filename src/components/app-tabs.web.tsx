import { TabList, Tabs, TabSlot, TabTrigger, type TabTriggerSlotProps } from 'expo-router/ui';
import { SymbolView, type AndroidSymbol, type SFSymbol } from 'expo-symbols';
import { Image, Pressable, StyleSheet, View } from 'react-native';

import { ThemedText } from './themed-text';

import { Spacing } from '@/constants/theme';
import { useTheme } from '@/hooks/use-theme';

const unselected = '#9E9E9E';

const subscriptionIcon = require('@/assets/images/tabIcons/subscription.png');

type TabItem = {
  name: string;
  href: '/' | '/categories' | '/subscription' | '/repeat' | '/profile';
  label: string;
  ios?: SFSymbol;
  web?: AndroidSymbol;
  image?: number;
};

const tabs: TabItem[] = [
  { name: 'home', href: '/', label: 'Home', ios: 'house', web: 'home' },
  { name: 'categories', href: '/categories', label: 'Categories', ios: 'square.grid.2x2', web: 'grid_view' },
  { name: 'subscription', href: '/subscription', label: 'Subscription', image: subscriptionIcon },
  { name: 'repeat', href: '/repeat', label: 'Repeat', ios: 'arrow.clockwise', web: 'autorenew' },
  { name: 'profile', href: '/profile', label: 'Profile', ios: 'person', web: 'person' },
];

export default function AppTabs() {
  const colors = useTheme();

  return (
    <Tabs style={styles.tabs}>
      <TabSlot style={styles.slot} />
      <TabList asChild>
        <View
          style={StyleSheet.flatten([
            styles.bar,
            { backgroundColor: '#FFFFFF', borderTopColor: colors.backgroundSelected },
          ])}>
          {tabs.map((tab) => (
            <TabTrigger key={tab.name} name={tab.name} href={tab.href} asChild>
              <TabButton label={tab.label} ios={tab.ios} web={tab.web} image={tab.image} />
            </TabTrigger>
          ))}
        </View>
      </TabList>
    </Tabs>
  );
}

function TabButton({
  label,
  ios,
  web,
  image,
  isFocused,
  ...props
}: TabTriggerSlotProps & { label: string; ios?: SFSymbol; web?: AndroidSymbol; image?: number }) {
  const colors = useTheme();
  const color = isFocused ? colors.button : unselected;

  return (
    <Pressable
      {...props}
      style={({ pressed }) => StyleSheet.flatten([styles.tab, pressed ? styles.pressed : undefined])}>
      {image ? (
        <Image source={image} style={StyleSheet.flatten([styles.icon, { tintColor: color }])} resizeMode="contain" />
      ) : (
        <SymbolView name={{ ios, web }} tintColor={color} size={22} />
      )}
      <ThemedText style={[styles.label, { color }]} numberOfLines={1}>
        {label}
      </ThemedText>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  tabs: {
    flex: 1,
  },
  slot: {
    flex: 1,
  },
  bar: {
    flexDirection: 'row',
    backgroundColor: '#FFFFFF',
    borderTopWidth: StyleSheet.hairlineWidth,
    paddingBottom: Spacing.two,
    paddingTop: Spacing.two,
  },
  tab: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    gap: 2,
    minWidth: 0,
  },
  pressed: {
    opacity: 0.7,
  },
  icon: {
    width: 22,
    height: 22,
  },
  label: {
    fontSize: 11,
    lineHeight: 14,
    fontWeight: 600,
  },
});
