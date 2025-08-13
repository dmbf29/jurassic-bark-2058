class Park < ApplicationRecord
  has_many :dinosaurs, dependent: :destroy
  validates :name, presence: true
end
