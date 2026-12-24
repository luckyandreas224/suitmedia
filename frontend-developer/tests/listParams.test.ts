import assert from 'node:assert/strict'
import { test } from 'node:test'
import { pageNumbers, parseParams, toSearch } from '../src/listParams.ts'

const defaults = { page: 1, size: 10, sort: '-published_at' }

test('list state survives a round trip through the URL', () => {
  const params = { page: 3, size: 50, sort: 'published_at' }
  assert.deepEqual(parseParams(toSearch(params)), params)
})

test('missing or invalid values fall back to the defaults', () => {
  for (const search of ['', '?page=0&size=7&sort=title', '?page=-2', '?page=1.5', '?page=abc'])
    assert.deepEqual(parseParams(search), defaults)
})

test('page numbers stay inside the range', () => {
  assert.deepEqual(pageNumbers(1, 28), [1, 2, 3, 4, 5])
  assert.deepEqual(pageNumbers(14, 28), [12, 13, 14, 15, 16])
  assert.deepEqual(pageNumbers(28, 28), [24, 25, 26, 27, 28])
  assert.deepEqual(pageNumbers(2, 3), [1, 2, 3])
})
