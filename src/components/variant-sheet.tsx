import { Image } from 'expo-image';
import { useEffect, useState } from 'react';
import { Modal, Pressable, StyleSheet, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import type { ProductVariant } from '@/components/product-section';
import { useTheme } from '@/hooks/use-theme';

type VariantSheetProps = {
  name: string;
  variants: ProductVariant[];
  onClose: () => void;
};

const ADD_GREEN = '#2EAD4F';
const SUBSCRIBE = '#F6C400';

function formatAmount(value: number) {
  return `AED ${value.toFixed(2)}`;
}

function VariantQty({ cartQty }: { cartQty: number }) {
  const theme = useTheme();
  const [quantity, setQuantity] = useState(cartQty);

  useEffect(() => {
    setQuantity(cartQty);
  }, [cartQty]);

  if (quantity <= 0) {
    return (
      <Pressable style={styles.addButton} onPress={() => setQuantity(1)}>
        <ThemedText style={styles.addText}>ADD</ThemedText>
      </Pressable>
    );
  }

  return (
    <View style={[styles.stepper, { borderColor: theme.productBorder }]}>
      <Pressable style={styles.stepperMinus} onPress={() => setQuantity((current) => Math.max(0, current - 1))}>
        <ThemedText style={styles.stepperText}>−</ThemedText>
      </Pressable>
      <View style={styles.stepperQty}>
        <ThemedText style={styles.stepperQtyText}>{quantity}</ThemedText>
      </View>
      <Pressable style={styles.stepperPlus} onPress={() => setQuantity((current) => current + 1)}>
        <ThemedText style={styles.stepperText}>+</ThemedText>
      </Pressable>
    </View>
  );
}

export function VariantSheet({ name, variants, onClose }: VariantSheetProps) {
  const theme = useTheme();
  const insets = useSafeAreaInsets();

  return (
    <Modal
      transparent
      animationType="fade"
      visible
      presentationStyle="overFullScreen"
      onRequestClose={onClose}
      statusBarTranslucent>
      <View style={styles.fill}>
        <Pressable style={styles.backdrop} onPress={onClose} />
        <View style={styles.dock}>
          <Pressable style={styles.close} onPress={onClose} hitSlop={8}>
            <ThemedText style={styles.closeText}>×</ThemedText>
          </Pressable>
          <View style={[styles.sheet, { paddingBottom: Math.max(insets.bottom, 16) }]}>
            <ThemedText style={styles.title}>{name}</ThemedText>
            <View style={styles.list}>
              {variants.map((variant) => (
                <View
                  key={variant.id}
                  style={[styles.card, { borderColor: theme.productBorder, backgroundColor: theme.background }]}>
                  <View style={[styles.imageWrap, { backgroundColor: theme.productImageBackground }]}>
                    {variant.countryIcon ? (
                      <Image source={{ uri: variant.countryIcon }} style={styles.flag} contentFit="cover" />
                    ) : null}
                    {variant.imageUrl ? (
                      <Image source={{ uri: variant.imageUrl }} style={styles.image} contentFit="contain" />
                    ) : null}
                  </View>
                  <View style={styles.details}>
                    <ThemedText style={styles.size}>{variant.quantityLabel}</ThemedText>
                    <ThemedText style={styles.price}>{formatAmount(variant.price)}</ThemedText>
                    <View style={styles.actions}>
                      <VariantQty cartQty={variant.cartQty} />
                      <Pressable style={styles.subscribe}>
                        <ThemedText style={styles.subscribeText}>SUBSCRIBE</ThemedText>
                      </Pressable>
                    </View>
                  </View>
                </View>
              ))}
            </View>
          </View>
        </View>
      </View>
    </Modal>
  );
}

const styles = StyleSheet.create({
  fill: {
    flex: 1,
    justifyContent: 'flex-end',
  },
  backdrop: {
    ...StyleSheet.absoluteFill,
    backgroundColor: 'rgba(0, 0, 0, 0.45)',
  },
  dock: {
    width: '100%',
    alignItems: 'center',
  },
  close: {
    width: 36,
    height: 36,
    borderRadius: 18,
    marginBottom: 10,
    backgroundColor: '#6B6B6B',
    alignItems: 'center',
    justifyContent: 'center',
  },
  closeText: {
    color: '#FFFFFF',
    fontSize: 22,
    lineHeight: 24,
    fontWeight: '500',
  },
  sheet: {
    width: '100%',
    backgroundColor: '#FFFFFF',
    borderTopLeftRadius: 22,
    borderTopRightRadius: 22,
    paddingTop: 18,
    paddingHorizontal: 16,
  },
  title: {
    fontSize: 18,
    lineHeight: 24,
    fontWeight: '800',
    marginBottom: 14,
  },
  list: {
    gap: 12,
    paddingBottom: 8,
  },
  card: {
    width: '100%',
    flexDirection: 'row',
    alignItems: 'center',
    borderWidth: 1,
    borderRadius: 12,
    padding: 10,
    gap: 12,
  },
  imageWrap: {
    width: 72,
    height: 72,
    borderRadius: 8,
    alignItems: 'center',
    justifyContent: 'center',
  },
  flag: {
    position: 'absolute',
    top: 4,
    left: 4,
    width: 18,
    height: 12,
    borderRadius: 2,
  },
  image: {
    width: 52,
    height: 52,
  },
  details: {
    flex: 1,
    gap: 4,
  },
  size: {
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '700',
  },
  price: {
    fontSize: 14,
    lineHeight: 18,
    fontWeight: '800',
  },
  actions: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    marginTop: 4,
  },
  addButton: {
    backgroundColor: ADD_GREEN,
    borderRadius: 6,
    paddingHorizontal: 18,
    paddingVertical: 7,
  },
  addText: {
    color: '#FFFFFF',
    fontSize: 13,
    lineHeight: 16,
    fontWeight: '800',
  },
  subscribe: {
    backgroundColor: SUBSCRIBE,
    borderRadius: 6,
    paddingHorizontal: 12,
    paddingVertical: 7,
  },
  subscribeText: {
    color: '#1A1A1A',
    fontSize: 12,
    lineHeight: 16,
    fontWeight: '800',
  },
  stepper: {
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
    alignItems: 'center',
    justifyContent: 'center',
  },
  stepperPlus: {
    width: 28,
    height: 28,
    backgroundColor: ADD_GREEN,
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
  },
});
