require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_rounds_prorated_amount_to_nearest_cent_with_halves_up
    assert_equal 33, Fees.refund(100, 1, 3)
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 51, Fees.refund(101, 1, 2)
  end

  def test_refund_endpoints_and_exact_amounts
    assert_equal 0, Fees.refund(101, 0, 3)
    assert_equal 101, Fees.refund(101, 3, 3)
    assert_equal 60, Fees.refund(120, 2, 4)
    assert_equal 0, Fees.refund(0, 2, 3)
  end

  def test_large_integer_amount_remains_exact
    total = 10**20 + 1
    assert_equal (total + 1) / 2, Fees.refund(total, 1, 2)
  end
end
