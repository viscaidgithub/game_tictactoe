class Game < ApplicationRecord
  include Moveable
  attribute :board, :json, default: {}

  before_validation :ensure_board_and_defaults, on: :create

  validates :board, length: { is: 9 }
  validates :current_player, inclusion: { in: %w[X O] }
  validates :status, inclusion: { in: %w[playing draw won] }, allow_nil: false

end
