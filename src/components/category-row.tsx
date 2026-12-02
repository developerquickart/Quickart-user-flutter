import { Image } from 'expo-image';
import { Pressable, ScrollView, StyleSheet, View, useWindowDimensions } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { useTheme } from '@/hooks/use-theme';

export type CategoryItem = {
  id: string;
  title: string;
  imageUrl: string;
};

type CategoryRowProps = {
  title: string;
  viewAll?: string;
  onViewAll?: () => void;
  data: CategoryItem[];
  onPressItem?: (item: CategoryItem) => void;
};

export function CategoryRow({ title, viewAll, onViewAll, data, onPressItem }: CategoryRowProps) {
  const theme = useTheme();
  const { width } = useWindowDimensions();
  const itemWidth = Math.min(92, Math.floor(width / 4.2));

  if (data.length === 0) {
    return null;
  }

  return (
    <View style={styles.section}>
      <View style={styles.heading}>
        <ThemedText style={styles.title}>{title}</ThemedText>
        {viewAll ? (
          <Pressable onPress={onViewAll} hitSlop={8}>
            <ThemedText style={[styles.viewAll, { color: theme.button }]}>{viewAll}</ThemedText>
          </Pressable>
        ) : null}
      </View>
      <ScrollView horizontal showsHorizontalScrollIndicator={false} contentContainerStyle={styles.list}>
        {data.map((item) => (
          <Pressable key={item.id} style={{ width: itemWidth }} onPress={() => onPressItem?.(item)}>
            <View style={[styles.imageWrap, { backgroundColor: theme.productImageBackground }]}>
              {item.imageUrl ? (
                <Image source={{ uri: item.imageUrl }} style={styles.image} contentFit="cover" />
              ) : null}
            </View>
            <ThemedText style={styles.name} numberOfLines={2}>
              {item.title}
            </ThemedText>
          </Pressable>
        ))}
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  section: {
    width: '100%',
    paddingTop: 18,
  },
  heading: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: 15,
  },
  title: {
    fontSize: 17,
    lineHeight: 22,
    fontWeight: '700',
  },
  viewAll: {
    fontSize: 14,
    lineHeight: 20,
    fontWeight: '500',
  },
  list: {
    paddingHorizontal: 15,
    paddingTop: 12,
    gap: 12,
  },
  imageWrap: {
    width: '100%',
    aspectRatio: 1,
    borderRadius: 12,
    overflow: 'hidden',
  },
  image: {
    width: '100%',
    height: '100%',
  },
  name: {
    marginTop: 6,
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '600',
    textAlign: 'center',
  },
});
