export const BASE_URL = 'https://web-production-31cac.up.railway.app/testnodejsapp';

export type DashboardPayload = {
  store_id: number;
  user_id: number;
  is_subscription: number;
  device_id: string;
  platform: string;
  zone_id: number;
};

export const dashboardPayload: DashboardPayload = {
  store_id: 7,
  user_id: 2,
  is_subscription: 1,
  device_id: 'fBP2A.250605.031.A3',
  platform: 'android',
  zone_id: 2,
};

export type HomeCategory = {
  title: string;
  cat_id: number;
  image: string;
  description: string;
};

export type HomeProductFeature = {
  id?: number;
  image?: string;
};

export type HomeProductVariant = {
  varient_id?: number | string;
  product_image?: string;
  price?: number | string;
  mrp?: number | string;
  unit?: string;
  quantity?: number | string;
  total_cart_qty?: number | string | null;
  country_icon?: string | null;
};

export type HomeProduct = {
  product_id?: number;
  varient_id?: number;
  product_name: string;
  price: number | string;
  mrp?: number | string;
  unit?: string;
  quantity?: number | string;
  product_image?: string;
  country_icon?: string;
  isFavourite?: boolean | string;
  feature_tags?: HomeProductFeature[];
  varients?: HomeProductVariant[];
  total_cart_qty?: number | string;
};

export type HomeBackgroundImage = {
  bg_image_color: string;
  bg_icon_color: string;
  home_bg_image: string;
};

export type HomeBanner = {
  banner_id: number | string;
  banner_name?: string;
  banner_image: string;
};

export type ActiveSubscriptionProduct = {
  order_cart_id?: string;
  product_name?: string;
  varient_image?: string;
};

export type ActiveSubscriptionOrder = {
  cart_id: string;
  subscription_id?: string;
  order_status?: string;
  productname?: string;
  prodList?: ActiveSubscriptionProduct[];
};

export type DashboardResponse = {
  status: string;
  message: string;
  banner?: HomeBanner[];
  activesub_ordlist?: ActiveSubscriptionOrder[];
  top_cat: HomeCategory[];
  topselling: HomeProduct[];
  recentselling: HomeProduct[];
  oneapi_bg_first_image?: HomeBackgroundImage | null;
};

export async function apiRequest<T>(path: string, body?: unknown): Promise<T> {
  const response = await fetch(`${BASE_URL}${path}`, {
    method: 'POST',
    headers: {
      Accept: 'application/json',
      'Content-Type': 'application/json',
    },
    body: body === undefined ? undefined : JSON.stringify(body),
  });

  const payload = (await response.json().catch(() => null)) as { message?: string } | null;

  if (!response.ok) {
    throw new Error(payload?.message || `Request failed (${response.status})`);
  }

  return payload as T;
}

export function fetchDashboard(body: DashboardPayload = dashboardPayload) {
  return apiRequest<DashboardResponse>('/api/oneapi', body);
}
