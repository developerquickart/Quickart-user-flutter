import { Image } from 'expo-image';
import { SymbolView } from 'expo-symbols';
import { useEffect, useState } from 'react';
import { Pressable, ScrollView, StyleSheet, View, useWindowDimensions } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { VariantSheet } from '@/components/variant-sheet';
import { useTheme } from '@/hooks/use-theme';

export type ProductVariant = {
  id: string;
  imageUrl: string;
  countryIcon: string;
  quantityLabel: string;
  price: number;
  mrp: number;
  cartQty: number;
};

export type ProductListItem = {
  id: string;
  name: string;
  imageUrl: string;
  price: number;
  mrp: number;
  quantityLabel: string;
  optionCount: number;
  variants?: ProductVariant[];
  countryIcon: string;
  featureIcons: string[];
  isFavourite: boolean;
  cartQty: number;
};

type ProductSectionProps = {
  title: string;
  subtitle?: string;
  viewAll?: string;
  onViewAll?: () => void;
  data: ProductListItem[];
};

const ADD_GREEN = '#2EAD4F';
const HEART = '#E53935';
const LIST_GAP = 12;
const LIST_PADDING = 15;

function formatAmount(value: number) {
  return `AED ${value.toFixed(2)}`;
}

function ProductCartControl({ cartQty, onOpenVariants }: { cartQty: number; onOpenVariants?: () => void }) {
  const theme = useTheme();
  const [quantity, setQuantity] = useState(cartQty);

  useEffect(() => {
    setQuantity(cartQty);
  }, [cartQty]);

  const decrease = () => {
    if (onOpenVariants) {
      onOpenVariants();
      return;
    }
    setQuantity((current) => current - 1);
  };

  const increase = () => {
    if (onOpenVariants) {
      onOpenVariants();
      return;
    }
    setQuantity((current) => current + 1);
  };

  if (quantity <= 0) {
    return (
      <Pressable style={styles.addButton} onPress={increase}>
        <ThemedText style={styles.addText}>ADD</ThemedText>
      </Pressable>
    );
  }

  return (
    <View style={[styles.stepper, { borderColor: theme.productBorder }]}>
      <Pressable style={styles.stepperMinus} onPress={decrease} hitSlop={6}>
        <ThemedText style={styles.stepperText}>−</ThemedText>
      </Pressable>
      <View style={styles.stepperQty}>
        <ThemedText style={styles.stepperQtyText}>{quantity}</ThemedText>
      </View>
      <Pressable style={styles.stepperPlus} onPress={increase} hitSlop={6}>
        <ThemedText style={styles.stepperText}>+</ThemedText>
      </Pressable>
    </View>
  );
}

export function ProductSection({ title, subtitle, viewAll, onViewAll, data }: ProductSectionProps) {
  const theme = useTheme();
  const { width } = useWindowDimensions();
  const cardWidth = Math.floor((width - LIST_PADDING * 2 - LIST_GAP) / 2);
  const imageSize = cardWidth - 16;
  const [sheetName, setSheetName] = useState('');
  const [sheetVariants, setSheetVariants] = useState<ProductVariant[] | null>(null);

  const openVariants = (item: ProductListItem) => {
    const variants = item.variants ?? [];
    if (variants.length <= 1) {
      return;
    }
    setSheetName(item.name);
    setSheetVariants(variants);
  };

  if (data.length === 0) {
    return null;
  }

  return (
    <View style={styles.section}>
      <View style={styles.heading}>
        <View style={styles.titles}>
          <ThemedText style={styles.title}>{title}</ThemedText>
          {subtitle ? (
            <ThemedText style={[styles.subtitle, { color: theme.subText }]}>{subtitle}</ThemedText>
          ) : null}
        </View>
        {viewAll ? (
          <Pressable onPress={onViewAll} hitSlop={8} disabled={!onViewAll}>
            <ThemedText style={[styles.viewAll, { color: theme.button }]}>{viewAll}</ThemedText>
          </Pressable>
        ) : null}
      </View>
      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        decelerationRate="fast"
        snapToInterval={cardWidth + LIST_GAP}
        snapToAlignment="start"
        disableIntervalMomentum
        contentContainerStyle={styles.list}>
        {data.map((item) => {
          const variants = item.variants ?? [];
          const featureIcons = item.featureIcons ?? [];
          const showMrp = item.mrp > 0 && item.mrp !== item.price;

          return (
            <View
              key={item.id}
              style={[
                styles.card,
                { width: cardWidth, borderColor: theme.productBorder, backgroundColor: theme.background },
              ]}>
              <View
                style={[
                  styles.media,
                  { width: imageSize, height: imageSize, backgroundColor: theme.productImageBackground },
                ]}>
                {item.imageUrl ? (
                  <Image source={{ uri: item.imageUrl }} style={styles.productImage} contentFit="contain" />
                ) : null}
                {item.countryIcon ? (
                  <Image source={{ uri: item.countryIcon }} style={styles.flag} contentFit="cover" />
                ) : null}
                <View style={[styles.heart, { borderColor: theme.productBorder }]}>
                  <SymbolView
                    name={{
                      ios: item.isFavourite ? 'heart.fill' : 'heart',
                      android: item.isFavourite ? 'favorite' : 'favorite_border',
                      web: item.isFavourite ? 'favorite' : 'favorite_border',
                    }}
                    tintColor={HEART}
                    size={16}
                  />
                </View>
                {featureIcons.length > 0 ? (
                  <View style={styles.tags}>
                    {featureIcons.slice(0, 3).map((icon) => (
                      <Image key={icon} source={{ uri: icon }} style={styles.tag} contentFit="contain" />
                    ))}
                  </View>
                ) : null}
                <ProductCartControl
                  cartQty={item.cartQty}
                  onOpenVariants={variants.length > 1 ? () => openVariants(item) : undefined}
                />
              </View>
              <View style={styles.info}>
                <ThemedText style={styles.name} numberOfLines={2}>
                  {item.name}
                </ThemedText>
                <View style={styles.meta}>
                  {item.quantityLabel ? (
                    <ThemedText style={[styles.quantity, { color: theme.subText }]}>{item.quantityLabel}</ThemedText>
                  ) : null}
                  {variants.length > 1 ? (
                    <Pressable style={styles.options} onPress={() => openVariants(item)} hitSlop={6}>
                      <ThemedText style={[styles.optionText, { color: theme.button }]}>
                        {variants.length} options
                      </ThemedText>
                      <SymbolView
                        name={{ ios: 'chevron.down', android: 'expand_more', web: 'expand_more' }}
                        tintColor={theme.button}
                        size={12}
                      />
                    </Pressable>
                  ) : null}
                </View>
                <View style={styles.priceRow}>
                  {showMrp ? (
                    <ThemedText style={[styles.mrp, { color: theme.subText }]}>{formatAmount(item.mrp)}</ThemedText>
                  ) : null}
                  <ThemedText style={styles.price}>{formatAmount(item.price)}</ThemedText>
                </View>
              </View>
            </View>
          );
        })}
      </ScrollView>
      {sheetVariants && sheetVariants.length > 0 ? (
        <VariantSheet name={sheetName} variants={sheetVariants} onClose={() => setSheetVariants(null)} />
      ) : null}
    </View>
  );
}

const styles = StyleSheet.create({
  section: {
    alignSelf: 'stretch',
    width: '100%',
    paddingTop: 18,
  },
  heading: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: LIST_PADDING,
    gap: 12,
  },
  titles: {
    flex: 1,
    gap: 2,
  },
  title: {
    fontSize: 16,
    lineHeight: 22,
    fontWeight: '800',
  },
  subtitle: {
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '500',
  },
  viewAll: {
    fontSize: 14,
    lineHeight: 20,
    fontWeight: '500',
  },
  list: {
    paddingHorizontal: LIST_PADDING,
    paddingTop: 12,
    paddingBottom: 4,
    gap: LIST_GAP,
  },
  card: {
    borderWidth: 1,
    borderRadius: 14,
    overflow: 'hidden',
  },
  media: {
    alignSelf: 'center',
    marginTop: 8,
  },
  productImage: {
    width: '100%',
    height: '100%',
  },
  flag: {
    position: 'absolute',
    top: 0,
    left: 0,
    width: 26,
    height: 18,
    borderRadius: 3,
  },
  heart: {
    position: 'absolute',
    top: 0,
    right: 0,
    width: 28,
    height: 28,
    borderRadius: 14,
    borderWidth: 1,
    backgroundColor: '#FFFFFF',
    alignItems: 'center',
    justifyContent: 'center',
  },
  tags: {
    position: 'absolute',
    left: 0,
    top: 28,
    gap: 4,
  },
  tag: {
    width: 18,
    height: 18,
  },
  addButton: {
    position: 'absolute',
    right: 0,
    bottom: 0,
    backgroundColor: ADD_GREEN,
    borderRadius: 8,
    paddingHorizontal: 14,
    paddingVertical: 7,
  },
  addText: {
    color: '#FFFFFF',
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '800',
  },
  stepper: {
    position: 'absolute',
    right: 0,
    bottom: 0,
    flexDirection: 'row',
    alignItems: 'center',
    height: 30,
    borderWidth: 1,
    borderRadius: 6,
    overflow: 'hidden',
    backgroundColor: '#FFFFFF',
  },
  stepperMinus: {
    width: 28,
    height: 28,
    backgroundColor: ADD_GREEN,
    borderTopLeftRadius: 6,
    borderBottomLeftRadius: 6,
    borderTopRightRadius: 0,
    borderBottomRightRadius: 0,
    alignItems: 'center',
    justifyContent: 'center',
  },
  stepperPlus: {
    width: 28,
    height: 28,
    backgroundColor: ADD_GREEN,
    borderTopLeftRadius: 0,
    borderBottomLeftRadius: 0,
    borderTopRightRadius: 6,
    borderBottomRightRadius: 6,
    alignItems: 'center',
    justifyContent: 'center',
  },
  stepperText: {
    color: '#FFFFFF',
    fontSize: 18,
    lineHeight: 20,
    fontWeight: '600',
  },
  stepperQty: {
    minWidth: 24,
    height: 28,
    paddingHorizontal: 4,
    backgroundColor: '#FFFFFF',
    alignItems: 'center',
    justifyContent: 'center',
  },
  stepperQtyText: {
    color: '#0A0A0A',
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '700',
    textAlign: 'center',
  },
  info: {
    paddingHorizontal: 10,
    paddingTop: 8,
    paddingBottom: 12,
    gap: 4,
  },
  name: {
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '700',
  },
  meta: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    minHeight: 16,
  },
  quantity: {
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '500',
  },
  options: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 2,
  },
  optionText: {
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '600',
  },
  priceRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
  },
  mrp: {
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '500',
    textDecorationLine: 'line-through',
  },
  price: {
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '800',
  },
});
