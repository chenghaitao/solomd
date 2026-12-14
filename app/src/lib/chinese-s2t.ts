/**
 * Simplified-to-Traditional conversion, using only the OpenCC dictionaries
 * needed for this direction.
 */
// @ts-ignore — opencc-js ships no TypeScript declarations
import { Converter } from 'opencc-js/cn2t';

const convert = Converter({ from: 'cn', to: 'tw' });

export function simplifiedToTraditional(text: string): string {
  return text ? convert(text) : '';
}
