class Measurement < ApplicationRecord
  attribute :performance, default: 0.0

  validates :contestant_id, presence: true
  validates :layout, :speed_wpm, :accuracy, :performance, :measured_at, presence: true
  validates :speed_wpm, numericality: { only_integer:true, greater_than_or_equal_to: 0 }
  validates :accuracy, numericality: { greater_than_or_equal_to: 0.0, less_than_or_equal_to: 1.0 }
  validates :performance, numericality: { only_integer:true, greater_than_or_equal_to: 0 }
  # TODO: Extract error messages to i18n
  validates :measured_at, comparison: {less_than_or_equal_to: Time.current, message: "can't be in the future" }

  attr_readonly :performance
  before_validation :calculate_performance, if: -> { speed_wpm_changed? || accuracy_changed? }

  # Scopes for filtering
  scope :by_contestant, ->(contestant_id) { where(contestant_id: contestant_id) }
  scope :by_layout, ->(layout) { where(layout: layout) if layout.present? }

  belongs_to :contestant

  private

  def calculate_performance
    self.performance = (speed_wpm * accuracy).to_i
  end
end
