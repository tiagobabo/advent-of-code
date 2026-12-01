p File
  .readlines('input.txt', chomp: true)
  .group_by(&:to_i)
  .sort_by { |_, occurrences| -occurrences.length }
  .take(3)
  .map(&:first)
  .inject(:*)
