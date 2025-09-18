require "minitest/autorun"
require_relative "../../src/warmup.rb"
require_relative "../../src/phonebook.rb"

class StudentTests < MiniTest::Test
    def setup
        @phonebook = PhoneBook.new
    end

    def test_public_fib
        assert_equal([], fib(0))
        assert_equal([0, 1, 1, 2], fib(4))
        assert_equal([0, 1, 1, 2, 3, 5], fib(6))
        assert_equal([0, 1, 1, 2, 3, 5, 8], fib(7))
        assert_equal([0, 1, 1, 2, 3, 5, 8, 13, 21], fib(9))
    end

    def test_public_ispalindrome
        assert_equal(true,  isPalindrome(8))
        assert_equal(true,  isPalindrome(333))
        assert_equal(false, isPalindrome(321))
        assert_equal(true,  isPalindrome(9009))
        assert_equal(false, isPalindrome(123456))
    end

    def test_public_nthmax
        assert_equal(9, nthmax(0, [5, 9, 1, 2]))
        assert_equal(8, nthmax(1, [7, 10, 3, 8]))
        assert_equal(6, nthmax(2, [6, 4, 9, 8, 4]))
        assert_nil(nthmax(4, [1, 3, 5, 7]))
    end

    def test_public_freq
        assert_equal("", freq(""))
        assert_equal("z", freq("zzzyy"))
        assert_equal("c", freq("abbccc"))
        assert_equal("1", freq("1122331"))
        assert_equal("m", freq("mmnnoommmm"))
    end
end
