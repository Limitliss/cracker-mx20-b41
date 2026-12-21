require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansExtendDueTest < Minitest::Test
  def test_overdue_renewal_starts_after_today
    assert_equal 17, Loans.extend_due(10, 3, 7)
    assert_equal 11, Loans.extend_due(10, 3, 1)
  end

  def test_unexpired_renewal_starts_after_previous_due_date
    assert_equal 17, Loans.extend_due(3, 10, 7)
  end

  def test_renewal_on_due_date
    assert_equal 17, Loans.extend_due(10, 10, 7)
  end
end
