/**
 * Traditional-to-Simplified conversion, using only the OpenCC dictionaries
 * needed for this direction.
 */
// @ts-ignore — opencc-js ships no TypeScript declarations
import { Converter } from 'opencc-js/t2cn';

const convert = Converter({ from: 'tw', to: 'cn' });

export function traditionalToSimplified(text: string): string {
  return text ? convert(text) : '';
}
