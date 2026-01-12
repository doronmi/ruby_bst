# The Tree Node's class
class Node
  include Comparable
  attr_accessor :value, :left_child, :right_child

  def initialize(value = nil)
    @value = value
    @left_child = nil
    @right_child = nil
  end

  def <=>(other)
    return nil unless other.is_a?(Node)

    @value <=> other.value
  end
end
