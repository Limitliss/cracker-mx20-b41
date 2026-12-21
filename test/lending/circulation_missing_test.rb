require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_entry_satisfies_only_one_request
    requests = [7, 3, 7, 3, 7].freeze
    stock = [7, 3].freeze
    assert_equal [7, 3, 7], Circulation.missing(requests, stock)
    assert_equal [7, 3, 7, 3, 7], requests
    assert_equal [7, 3], stock
  end

  def test_duplicate_stock_and_empty_inputs
    assert_equal [7], Circulation.missing([7, 7, 7], [7, 7])
    assert_equal [], Circulation.missing([7], [7, 7])
    assert_equal [3, 3], Circulation.missing([3, 3], [])
    assert_equal [], Circulation.missing([], [7])
  end
end
