# The Binary Tree class
class Tree
  def initialize(arr)
    @arr = arr.sort.uniq # sort and remove duplicates
    @root = build_tree(@arr, 0, @arr.size - 1)
  end

  # takes an array of data and turns it into a balanced binary tree full of Node objects
  #  appropriately placed (don’t forget to sort and remove duplicates!).
  #  Return the level-0 root node.
  def build_tree(arr, start_index, end_index)
    return nil if start_index > end_index

    middle_index = ((start_index + end_index) / 2).round
    root = Node.new(arr[middle_index])
    root.left_child = build_tree(arr, start_index, middle_index - 1)
    root.right_child = build_tree(arr, middle_index + 1, end_index)
    root
  end

  def insert(val, root = @root)
    return Node.new(val) if root.nil? # tree is empty

    if val < root.value
      root.left_child = insert(val, root.left_child)
    elsif val > root.value
      root.right_child = insert(val, root.right_child)
    end

    root
  end

  def delete(val, root = @root) # rubocop:disable Metrics/AbcSize,Metrics/MethodLength
    return root if root.nil?

    if root.value > val
      root.left_child = delete(val, root.left_child)
    elsif root.value < val
      root.right_child = delete(val, root.right_child)
    else
      # 0 or 1 children
      return root.right_child if root.left_child.nil?
      return root.left_child if root.right_child.nil?

      # 2 children
      succ = get_successor(root)
      root.value = succ.value
      root.right_child = delete(succ.value, root.right_child)
    end
    root
  end

  def get_successor(curr)
    curr = curr.right_child
    curr = curr.left_child while curr.nil? || curr.left_child.nil?
    curr
  end

  # accepts a value and returns the node with the given value.
  def find(val)
    curr = @root
    until curr.nil? || curr.value == val # rubocop:disable Style/WhileUntilModifier
      curr = val < curr.value ? curr.left_child : curr.right_child
    end
    curr
  end

  # traverse the tree in breadth-first level order and yield each node to the provided block.
  # This method can be implemented using either iteration or recursion.
  # Return an array of values if no block is given
  def level_order(curr = @root) # rubocop:disable Metrics/MethodLength
    return if curr.nil?

    # Use an array as a queue (FIFO - First In, First Out)
    queue = []
    queue.push(curr)

    # An array to store the result of the traversal
    result = []

    until queue.empty?
      # Dequeue the first node from the queue
      current_node = queue.shift
      result.push(current_node.value)

      # Enqueue the left child if it exists
      queue.push(current_node.left_child) if current_node.left_child

      # Enqueue the right child if it exists
      queue.push(current_node.right_child) if current_node.right_child
    end

    result # Returns an array of values in BFS order
  end

  # traverse the tree in inorder depth-first order and yield each node to the provided block.
  # Return an array of values if no block is given
  def inorder(curr = @root, &my_block)
    return if curr.nil?

    inorder(curr.left_child, &my_block)
    my_block.call(curr.value)
    inorder(curr.right_child, &my_block)
  end

  # traverse the tree in preorder depth-first order and yield each node to the provided block.
  # Return an array of values if no block is given
  def preorder(curr = @root, &my_block)
    return if curr.nil?

    my_block.call(curr.value)
    preorder(curr.left_child, &my_block)
    preorder(curr.right_child, &my_block)
  end

  # traverse the tree in postorder depth-first order and yield each node to the provided block.
  # Return an array of values if no block is given
  def postorder(curr = @root, &my_block)
    return if curr.nil?

    postorder(curr.left_child, &my_block)
    postorder(curr.right_child, &my_block)
    my_block.call(curr.value)
  end

  # Returns the depth of the node containing that value.
  # Depth is defined as the number of edges in the path from that node to the tree’s root node.
  # If the value is not found in the tree, the method should return nil.
  def height(val)
    return nil if find(val).nil?

    curr = @root
    depth = 1
    until curr.nil? || curr.value == val
      curr = val < curr.value ? curr.left_child : curr.right_child
      depth += 1
    end
    depth
  end

  # checks if the tree is balanced
  def balanced?
    check_balance_and_height != -1
  end

  def check_balance_and_height(curr = @root)
    left_height = curr.left_child ? check_balance_and_height(curr.left_child) : 0
    # If left subtree is unbalanced, the whole tree is
    return -1 if left_height == -1

    right_height = curr.right_child ? check_balance_and_height(curr.right_child) : 0
    # If right subtree is unbalanced, the whole tree is
    return -1 if right_height == -1

    # Check if the current node is balanced
    if (left_height - right_height).abs > 1 # rubocop:disable Style/GuardClause
      return -1 # rubocop:disable Style/RedundantReturn
    else
      # Return the height of the current node's subtree
      return [left_height, right_height].max + 1 # rubocop:disable Style/RedundantReturn
    end
  end

  # rebalances an unbalanced tree.
  #   use a traversal method to provide a new array to the #build_tree method.
  def rebalance!
    return nil if @root.nil?

    # Get all values in sorted order
    sorted_values = []
    inorder(@root) do |val|
      sorted_values.push(val)
    end

    p "sorted values: #{sorted_values}"

    # Build a new balanced tree
    @root = build_balanced_tree(sorted_values, 0, sorted_values.length - 1)
  end

  # Build a balanced BST from a sorted array
  def build_balanced_tree(values, start_index, end_index)
    # Base case for recursion
    return nil if start_index > end_index

    # Find the middle element to serve as the root
    mid_index = (start_index + end_index) / 2
    node = Node.new(values[mid_index])

    # Recursively build left and right subtrees
    node.left_child = build_balanced_tree(values, start_index, mid_index - 1)
    node.right_child = build_balanced_tree(values, mid_index + 1, end_index)

    node
  end

  def pretty_print(node = @root, prefix = "", is_left = true)
    pretty_print(node.right_child, "#{prefix}#{is_left ? "│   " : "    "}", false) if node.right_child
    puts "#{prefix}#{is_left ? "└── " : "┌── "}#{node.value}"
    pretty_print(node.left_child, "#{prefix}#{is_left ? "    " : "│   "}", true) if node.left_child
  end
end
