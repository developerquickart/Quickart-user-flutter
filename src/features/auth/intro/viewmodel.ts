import type { IntroModel } from './model';

export function useIntroViewModel(): IntroModel {
  return { title: 'Intro', feature: 'Auth' };
}
