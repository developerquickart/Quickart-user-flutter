import { Image } from 'expo-image';
import { router } from 'expo-router';
import { Pressable, ScrollView, StyleSheet, View, useWindowDimensions } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { useTheme } from '@/hooks/use-theme';

export type ActiveSubscriptionItem = {
  id: string;
  name: string;
  imageUrl: string;
};

type ActiveSubscriptionsProps = {
  data: ActiveSubscriptionItem[];
};

const ACTIVE_GREEN = '#2EAD4F';

const CARD_RADIUS = 14;

export function ActiveSubscriptions({ data }: ActiveSubscriptionsProps) {
  const theme = useTheme();
  const { width } = useWindowDimensions();
  const cardWidth = Math.round(width * 0.46);

  if (data.length === 0) {
    return null;
  }

  return (
    <View style={styles.section}>
      <View style={styles.heading}>
        <ThemedText style={styles.title}>YOUR ACTIVE SUBSCRIPTION'S</ThemedText>
        <Pressable onPress={() => router.push('/subscription')} hitSlop={8}>
          <ThemedText style={[styles.viewAll, { color: theme.button }]}>View all</ThemedText>
        </Pressable>
      </View>
      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        contentContainerStyle={styles.list}>
        {data.map((item) => (
          <View
            key={item.id}
            style={[
              styles.card,
              { width: cardWidth, borderColor: theme.naturalWhite, backgroundColor: theme.background },
            ]}>
            <View style={styles.badge}>
              <ThemedText style={styles.badgeText}>ACTIVE</ThemedText>
            </View>
            <View style={styles.content}>
              <ThemedText style={styles.name} numberOfLines={2}>
                {item.name}
              </ThemedText>
              {item.imageUrl ? (
                <Image
                  source={{ uri: item.imageUrl }}
                  style={[styles.image, { backgroundColor: theme.productImageBackground }]}
                  contentFit="contain"
                />
              ) : (
                <View style={[styles.image, { backgroundColor: theme.productImageBackground }]} />
              )}
            </View>
          </View>
        ))}
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  section: {
    alignSelf: 'stretch',
    width: '100%',
    paddingTop: 16,
  },
  heading: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 15,
    gap: 12,
  },
  title: {
    flex: 1,
    fontSize: 15,
    lineHeight: 20,
    fontWeight: '800',
  },
  viewAll: {
    fontSize: 14,
    lineHeight: 20,
    fontWeight: '500',
  },
  list: {
    paddingHorizontal: 15,
    paddingTop: 14,
    paddingBottom: 4,
    gap: 12,
  },
  card: {
    borderWidth: 1,
    borderRadius: CARD_RADIUS,
    overflow: 'hidden',
  },
  content: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingTop: 18,
    paddingLeft: 10,
  },
  badge: {
    position: 'absolute',
    top: 0,
    left: 0,
    margin: 0,
    backgroundColor: ACTIVE_GREEN,
    borderTopLeftRadius: CARD_RADIUS,
    borderTopRightRadius: 0,
    borderBottomLeftRadius: 0,
    borderBottomRightRadius: 12,
    paddingHorizontal: 8,
    paddingVertical: 3,
  },
  badgeText: {
    color: '#FFFFFF',
    fontSize: 10,
    lineHeight: 14,
    fontWeight: '700',
  },
  name: {
    flex: 1,
    margin: 0,
    fontSize: 13,
    lineHeight: 16,
    fontWeight: '600',
  },
  image: {
    width: 48,
    height: 48,
    marginBottom: 5,
  },
});
