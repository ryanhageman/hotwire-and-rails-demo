Request.destroy_all
Comment.destroy_all

statuses = [
  "Pending Review",
  "Awaiting Documentation",
  "Approved - Standby for Launch Window",
  "Denied - Restricted Zone",
  "Quarantine Hold",
  "Expired - Resubmit"
]

destinations = [
  "Alpha Centauri Mining Colony",
  "Titan Research Station",
  "Andromeda Trade Hub",
  "Kepler-442b Settlement",
  "Mars Orbital Platform",
  "Europa Deep Sea Base",
  "Proxima Station",
  "Betelgeuse Refueling Depot",
  "The Helix Nebula Observatory",
  "Trappist-1e Terraforming Site"
]

vessels = ["SS Wanderer", "Nebula Runner", "Cargo Hauler IX", "The Drifter", "Starlance", "Void Jumper"]

comment_templates = [
  "Missing inoculation records for Sector 7",
  "Cargo manifest doesn't match bio-scanner results",
  "This vessel isn't rated for Helix Nebula radiation",
  "Your pilot's license expired 3 cycles ago",
  "Approved pending fuel tax payment",
  "ALERT: This route passes through contested space",
  "Quarantine protocols require 14-day hold",
  "Documentation uploaded successfully",
  "Awaiting clearance from destination port authority",
  "Re-route suggested due to solar flare activity"
]

15.times do |i|
  request = Request.create!(
    title: "#{vessels.sample} → #{destinations.sample}",
    status: statuses.sample,
    content: "Requesting travel clearance for #{rand(1..8)} passengers and #{rand(50..500)} tons cargo."
  )

  rand(0..4).times do
    request.comments.create!(body: comment_templates.sample)
  end
end

puts "Created #{Request.count} travel permit requests with #{Comment.count} comments"
