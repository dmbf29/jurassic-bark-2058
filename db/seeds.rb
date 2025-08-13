puts "Cleaning the DB..."
Park.destroy_all

puts "Creating a park..."
Park.create!(
  name: 'Jurrasic Bark',
  banner_url: 'https://i.ytimg.com/vi/GDuVHHf5eJk/maxresdefault.jpg'
)
puts "... created #{Park.count} park."
