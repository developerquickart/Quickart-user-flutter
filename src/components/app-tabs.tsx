import { NativeTabs } from 'expo-router/unstable-native-tabs';

import { useTheme } from '@/hooks/use-theme';

const unselected = '#9E9E9E';

export default function AppTabs() {
  const colors = useTheme();

  return (
    <NativeTabs
      backgroundColor="#FFFFFF"
      blurEffect="none"
      indicatorColor={colors.button}
      tintColor={colors.button}
      iconColor={{ default: unselected, selected: colors.button }}
      labelStyle={{
        default: { color: unselected },
        selected: { color: colors.button },
      }}>
      <NativeTabs.Trigger name="index" disableTransparentOnScrollEdge>
        <NativeTabs.Trigger.Label>Home</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon sf={{ default: 'house', selected: 'house.fill' }} md="home" />
      </NativeTabs.Trigger>

      <NativeTabs.Trigger name="categories" disableTransparentOnScrollEdge>
        <NativeTabs.Trigger.Label>Categories</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon
          sf={{ default: 'square.grid.2x2', selected: 'square.grid.2x2.fill' }}
          md="grid_view"
        />
      </NativeTabs.Trigger>

      <NativeTabs.Trigger name="subscription" disableTransparentOnScrollEdge>
        <NativeTabs.Trigger.Label>Subscription</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon
          src={require('@/assets/images/tabIcons/subscription.png')}
          renderingMode="template"
        />
      </NativeTabs.Trigger>

      <NativeTabs.Trigger name="repeat" disableTransparentOnScrollEdge>
        <NativeTabs.Trigger.Label>Repeat</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon sf="arrow.clockwise" md="autorenew" />
      </NativeTabs.Trigger>

      <NativeTabs.Trigger name="profile" disableTransparentOnScrollEdge>
        <NativeTabs.Trigger.Label>Profile</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon sf={{ default: 'person', selected: 'person.fill' }} md="person" />
      </NativeTabs.Trigger>
    </NativeTabs>
  );
}
