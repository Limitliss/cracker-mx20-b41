require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_and_sorts_unique_borrowers
    log = [9, 2, 9, 5, 2, 9, 1, 1].freeze
    assert_equal [1, 2, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 2, 9, 5, 2, 9, 1, 1], log
  end

  def test_excludes_single_loans_and_handles_empty_log
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2].freeze)
    assert_equal [], Circulation.repeat_borrowers([].freeze)
    assert_equal [4], Circulation.repeat_borrowers([4, 4].freeze)
  end
end
