require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_uses_weights_one_then_three_from_the_left
    assert Catalog.checksum?('0100000000007'.freeze)
    assert Catalog.checksum?('0000000000017'.freeze)
    assert Catalog.checksum?('1000000000009'.freeze)
  end

  def test_rejects_checksums_valid_only_with_reversed_weights
    refute Catalog.checksum?('0100000000003'.freeze)
    refute Catalog.checksum?('0000000000013'.freeze)
  end

  def test_accepts_zero_weighted_sum
    assert Catalog.checksum?('0000000000000'.freeze)
  end
end
