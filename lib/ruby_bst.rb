# frozen_string_literal: true

require_relative "ruby_bst/version"
require_relative "ruby_bst/tree"
require_relative "ruby_bst/node"

arr = Array.new(15) { rand(1..100) }
p "Array is: #{arr}"
puts "\nCreating tree..."
tr = Tree.new(arr)

puts "Tree is balanced? - #{tr.balanced?}"

puts "Pretty print:"
tr.pretty_print

puts "\nLevel order: "
p(tr.level_order { |val| print "#{val}, " })
puts "\nPreorder: "
tr.preorder { |val| print "#{val}, " }
puts "\nInorder: "
p(tr.inorder { |val| print "#{val}, " })
puts "\nPostorder: "
p(tr.postorder { |val| print "#{val}, " })

tr.insert(200)
tr.insert(300)
tr.insert(400)
tr.insert(500)

puts "\nTree after insertion:"
tr.pretty_print

puts "Tree is balanced? - #{tr.balanced?}"
puts "\nRebalancing..."
tr.rebalance!
puts "\nTree after balancing:"
tr.pretty_print
puts "\nTree is balanced? - #{tr.balanced?}"

puts "Level order: "
p(tr.level_order { |val| print "#{val}, " })
puts "Preorder: "
p(tr.preorder { |val| print "#{val}, " })
puts "Inorder: "
p(tr.inorder { |val| print "#{val}, " })
puts "Postorder: "
p(tr.postorder { |val| print "#{val}, " })
