class Request < ApplicationRecord
  has_many :comments, dependent: :destroy
end
