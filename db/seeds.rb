# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command
100.times do |i|
Task.create(
title: "Task #{i+1}",
description: "Description for task #{i+1}",
completed: [ true, false ].sample
)
end


puts "Seeded 100 tasks successfully!"
