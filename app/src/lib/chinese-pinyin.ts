/**
 * Pinyin conversion, isolated from OpenCC so its dictionary is loaded only
 * for the copy-as-pinyin command.
 */
import { pinyin as pinyinFn } from 'pinyin-pro';

export function pinyin(
  text: string,
  opts: { tone?: boolean; separator?: string } = {},
): string {
  if (!text) return '';
  const { tone = false, separator = ' ' } = opts;
  const result = pinyinFn(text, {
    toneType: tone ? 'symbol' : 'none',
    type: 'string',
    separator,
  });
  return typeof result === 'string' ? result.toLowerCase() : String(result).toLowerCase();
}
