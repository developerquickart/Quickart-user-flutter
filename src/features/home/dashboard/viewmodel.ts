import { useFocusEffect } from 'expo-router';
import { useCallback, useEffect, useRef, useState } from 'react';

import {
  fetchDashboard,
  type ActiveSubscriptionOrder,
  type HomeProduct,
  type HomeProductVariant,
} from '@/api/api-request';
import type { ProductListItem, ProductVariant } from '@/components/product-section';

import type { DashboardModel } from './model';

const emptyDashboard: DashboardModel = {
  status: 'loading',
  message: '',
  backgroundImage: '',
  textColor: '#2E317E',
  iconColor: '#2E317E',
  banners: [],
  activeSubscriptions: [],
  categories: [],
  bestSellers: [],
  trending: [],
};

function toAmount(value: number | string | null | undefined) {
  const amount = typeof value === 'number' ? value : Number(value);
  return Number.isFinite(amount) ? amount : 0;
}

function toActiveSubscription(order: ActiveSubscriptionOrder, index: number) {
  const product = order.prodList?.[0];
  return {
    id: String(order.cart_id || order.subscription_id || index),
    name: order.productname || product?.product_name || 'Subscription',
    imageUrl: product?.varient_image ?? '',
  };
}

function productImage(url?: string) {
  return url && url !== 'N/A' ? url : '';
}

function toVariant(variant: HomeProductVariant, index: number): ProductVariant {
  const quantity = variant.quantity ? String(variant.quantity) : '';
  const unit = variant.unit ?? '';

  return {
    id: String(variant.varient_id ?? index),
    imageUrl: productImage(variant.product_image),
    countryIcon: variant.country_icon ?? '',
    quantityLabel: [quantity, unit].filter(Boolean).join(' '),
    price: toAmount(variant.price),
    mrp: toAmount(variant.mrp),
    cartQty: toAmount(variant.total_cart_qty),
  };
}

function toBestSeller(item: HomeProduct, index: number): ProductListItem {
  const quantity = item.quantity ? String(item.quantity) : '';
  const unit = item.unit ?? '';
  const variants = (item.varients ?? []).map(toVariant);

  return {
    id: String(item.varient_id ?? item.product_id ?? index),
    name: item.product_name,
    imageUrl: productImage(item.product_image),
    price: toAmount(item.price),
    mrp: toAmount(item.mrp),
    quantityLabel: [quantity, unit].filter(Boolean).join(' '),
    optionCount: variants.length,
    variants,
    countryIcon: item.country_icon ?? '',
    featureIcons: (item.feature_tags ?? []).map((tag) => tag.image).filter((icon): icon is string => Boolean(icon)),
    isFavourite: item.isFavourite === true || item.isFavourite === 'true',
    cartQty: toAmount(item.total_cart_qty),
  };
}

let latestDashboard: DashboardModel = emptyDashboard;

function failedDashboard(current: DashboardModel, message: string): DashboardModel {
  if (current.status === 'ready') {
    return { ...current, message };
  }
  return {
    status: 'error',
    message,
    backgroundImage: '',
    textColor: '#2E317E',
    iconColor: '#2E317E',
    banners: [],
    activeSubscriptions: [],
    categories: [],
    bestSellers: [],
    trending: [],
  };
}

export function useDashboardViewModel(): DashboardModel {
  const [dashboard, setDashboard] = useState<DashboardModel>(latestDashboard);
  const requestId = useRef(0);
  const mounted = useRef(true);

  useEffect(() => {
    mounted.current = true;
    return () => {
      mounted.current = false;
    };
  }, []);

  const applyDashboard = useCallback((next: DashboardModel) => {
    latestDashboard = next;
    if (mounted.current) {
      setDashboard(next);
    }
  }, []);

  const loadDashboard = useCallback(() => {
    const id = requestId.current + 1;
    requestId.current = id;

    fetchDashboard()
      .then((response) => {
        if (id !== requestId.current) {
          return;
        }
        if (response.status !== '1') {
          applyDashboard(failedDashboard(latestDashboard, response.message || 'Could not load the dashboard.'));
          return;
        }

        const background = response.oneapi_bg_first_image;
        applyDashboard({
          status: 'ready',
          message: response.message,
          backgroundImage: background?.home_bg_image ?? '',
          textColor: background?.bg_image_color || '#2E317E',
          iconColor: background?.bg_icon_color || '#2E317E',
          banners: (response.banner ?? [])
            .filter((banner) => Boolean(banner.banner_image))
            .map((banner) => ({
              id: String(banner.banner_id),
              imageUrl: banner.banner_image,
            })),
          activeSubscriptions: (response.activesub_ordlist ?? []).map(toActiveSubscription),
          categories: (response.top_cat ?? []).map((category, index) => ({
            id: String(category.cat_id ?? index),
            title: category.title,
            imageUrl: category.image && category.image !== 'N/A' ? category.image : '',
          })),
          bestSellers: (response.topselling ?? []).map(toBestSeller),
          trending: (response.recentselling ?? []).map(toBestSeller),
        });
      })
      .catch((error: unknown) => {
        if (id !== requestId.current) {
          return;
        }
        const message = error instanceof Error ? error.message : 'Could not load the dashboard.';
        applyDashboard(failedDashboard(latestDashboard, message));
      });
  }, [applyDashboard]);

  useFocusEffect(
    useCallback(() => {
      loadDashboard();
    }, [loadDashboard]),
  );

  return dashboard;
}
