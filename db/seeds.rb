# db/seeds.rb

require 'faker'

# Clear existing data
Measurement.delete_all
Contestant.delete_all

# Create 3 contestants
3.times do
  contestant = Contestant.create!(
    name: Faker::Name.name
  )

  # Create 5 measurements for each contestant
  5.times do
    Measurement.create!(
      contestant: contestant,
      layout: %w[qwerty dvorak colemak].sample,
      speed_wpm: rand(40..120),
      accuracy: rand(0.66..1.0).round(2)
    )
  end
end
