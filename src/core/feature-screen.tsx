import { ScrollView, StyleSheet, View } from 'react-native';

import { ScreenHeader } from '@/components/screen-header';
import { ThemedText } from '@/components/themed-text';
import { Spacing } from '@/constants/theme';
import { useTabBarInset } from '@/hooks/use-tab-bar-inset';
import { useTheme } from '@/hooks/use-theme';

export function FeatureScreen({ title, feature }: { title: string; feature: string }) {
  const theme = useTheme();
  const tabBarInset = useTabBarInset();

  return (
    <View style={[styles.screen, { backgroundColor: theme.background }]}>
      <ScreenHeader title={title} />
      <ScrollView
        contentContainerStyle={[styles.body, { paddingBottom: tabBarInset + Spacing.four }]}
        showsVerticalScrollIndicator={false}>
        <ThemedText themeColor="subText">{feature}</ThemedText>
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
  },
  body: {
    padding: Spacing.four,
  },
});
