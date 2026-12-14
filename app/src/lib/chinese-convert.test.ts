import assert from 'node:assert/strict';
import { test } from 'node:test';
import { simplifiedToTraditional } from './chinese-s2t.ts';
import { traditionalToSimplified } from './chinese-t2s.ts';
import { pinyin } from './chinese-pinyin.ts';

test('OpenCC conversions preserve the existing command behavior', () => {
  assert.equal(simplifiedToTraditional('汉字'), '漢字');
  assert.equal(traditionalToSimplified('漢字'), '汉字');
  assert.equal(simplifiedToTraditional(''), '');
});

test('pinyin conversion loads and formats its own dictionary', () => {
  assert.equal(pinyin('你好'), 'ni hao');
  assert.equal(pinyin('你好', { tone: true, separator: '-' }), 'nǐ-hǎo');
  assert.equal(pinyin(''), '');
});
