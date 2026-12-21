require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_order
    [[12, 3, 12, 3], [3, 12, 3, 12], [12, 3, 0]].each do |log|
      original = log.dup
      expected = log.include?(0) ? [0, 1] : [3, 2]
      assert_equal expected, Circulation.favourite(log.freeze)
      assert_equal original, log
    end
  end

  def test_frequency_takes_priority_over_id
    assert_equal [12, 3], Circulation.favourite([3, 12, 12, 3, 12].freeze)
  end

  def test_empty_and_single_book_logs
    assert_nil Circulation.favourite([].freeze)
    assert_equal [7, 1], Circulation.favourite([7].freeze)
  end
end
