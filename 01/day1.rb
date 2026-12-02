num2freq = {}

File.open('input.txt', 'r').each do |n|
  n = n.to_i
  if num2freq[n] then
    num2freq[n] = num2freq[n] + 1
  else
    num2freq[n] = 1
  end
end

# This will make an array of [[n1, f1], [n2, f2], ...], in order
num2freq = num2freq.sort_by {|n, f| -f}

n1 = num2freq[0][0]
n2 = num2freq[1][0]
n3 = num2freq[2][0]

puts "Most common: " + (n1 * n2 * n3).to_s


last = num2freq.length - 1
n1 = num2freq[last][0]
n2 = num2freq[last - 1][0]
n3 = num2freq[last - 2][0]

puts "Least common: " + (n1 * n2 * n3).to_s

