import { router } from 'expo-router';
import { ScrollView, StatusBar, StyleSheet, View } from 'react-native';

import { ActiveSubscriptions } from '@/components/active-subscriptions';
import { BannerSlider } from '@/components/banner-slider';
import { CategoryRow } from '@/components/category-row';
import { HomeBackground } from '@/components/home-background';
import { ProductSection } from '@/components/product-section';
import { ThemedText } from '@/components/themed-text';
import { useTabBarInset } from '@/hooks/use-tab-bar-inset';
import { useTheme } from '@/hooks/use-theme';

import { DashboardHeader } from './header';
import { useDashboardViewModel } from './viewmodel';

export default function DashboardView() {
  const theme = useTheme();
  const tabBarInset = useTabBarInset();
  const { status, message, backgroundImage, textColor, iconColor, banners, activeSubscriptions, categories, bestSellers, trending } =
    useDashboardViewModel();

  return (
    <View collapsable={false} style={[styles.screen, { backgroundColor: theme.background }]}>
      <StatusBar barStyle="dark-content" translucent backgroundColor="transparent" />
      <ScrollView
        style={styles.scroll}
        contentInsetAdjustmentBehavior="never"
        automaticallyAdjustsScrollIndicatorInsets={false}
        contentContainerStyle={[styles.content, { paddingBottom: tabBarInset }]}
        showsVerticalScrollIndicator={false}>
        <HomeBackground imageUrl={backgroundImage}>
          <DashboardHeader textColor={textColor} iconColor={iconColor} />
          {status === 'error' ? (
            <ThemedText style={[styles.errorText, { color: textColor }]}>{message}</ThemedText>
          ) : null}
        </HomeBackground>
        <BannerSlider data={banners} overlap={50} />
        <ActiveSubscriptions data={activeSubscriptions} />
        <CategoryRow
          title="CATEGORIES"
          viewAll="View all"
          onViewAll={() => router.push('/categories')}
          data={categories}
          onPressItem={(item) =>
            router.push({
              pathname: '/catalog/sub-categories',
              params: { catId: item.id, title: item.title },
            })
          }
        />
        <ProductSection
          title="BEST SELLERS"
          viewAll="View all"
          onViewAll={() => router.push('/catalog/top-deals')}
          data={bestSellers}
        />
        <ProductSection
          title="TRENDING PRODUCTS"
          viewAll="View all"
          onViewAll={() => router.push('/catalog/trending')}
          data={trending}
        />
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: '#FFFFFF',
  },
  scroll: {
    flex: 1,
  },
  content: {
    flexGrow: 1,
    alignItems: 'center',
  },
  errorText: {
    paddingHorizontal: 15,
    paddingTop: 7,
    fontSize: 13,
    lineHeight: 18,
  },
});
