require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesWaiverTest < Minitest::Test
  def test_zero_charges_do_not_prevent_positive_waiver
    charges = [0, 40, 10, 10, 0].freeze
    assert_equal 50, Fees.waiver(charges)
    assert_equal [0, 40, 10, 10, 0], charges
  end

  def test_empty_zero_only_and_positive_charges
    assert_equal 0, Fees.waiver([])
    assert_equal 0, Fees.waiver([0, 0])
    assert_equal 0, Fees.waiver([25])
    assert_equal 40, Fees.waiver([10, 40])
    assert_equal 10, Fees.waiver([10, 10])
  end
end
