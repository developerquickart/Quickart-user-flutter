import type { ActiveSubscriptionItem } from '@/components/active-subscriptions';
import type { BannerSlide } from '@/components/banner-slider';
import type { CategoryItem } from '@/components/category-row';
import type { ProductListItem } from '@/components/product-section';

export type DashboardModel = {
  status: 'loading' | 'ready' | 'error';
  message: string;
  backgroundImage: string;
  textColor: string;
  iconColor: string;
  banners: BannerSlide[];
  activeSubscriptions: ActiveSubscriptionItem[];
  categories: CategoryItem[];
  bestSellers: ProductListItem[];
  trending: ProductListItem[];
};
