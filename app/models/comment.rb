class Comment < ApplicationRecord
  belongs_to :request

  after_create_commit -> { broadcast_append_to request, target: "comments" }
end
