module Moveable
  extend ActiveSupport::Concern

  WIN_LINES = [
    [0,1,2], [3,4,5], [6,7,8], # rows
    [0,3,6], [1,4,7], [2,5,8], # cols
    [0,4,8], [2,4,6]           # diags
  ].freeze

  def make_move(index)
    index = index.to_i
    return false unless status == "playing"
    return false unless index.between?(0,8)
    return false unless board[index].blank?

    board[index] = current_player
    check_game_over
    switch_player unless status == "won"
    save
  end

  def reset!
    self.board = Array.new(9, "")
    self.current_player = "X"
    self.status = "playing"
    self.winner = nil
    save!
  end

  def to_h
    {
      id: id,
      board: board,
      current_player: current_player,
      status: status,
      winner: winner
    }
  end


  def ensure_board_and_defaults
    self.board = Array.new(9, "") if board.blank?
    self.current_player ||= "X"
    self.status ||= "playing"
  end

  def switch_player
    self.current_player = (current_player == "X" ? "O" : "X")
  end

  def check_game_over
    line_winner = find_winning_line

    if line_winner
      self.status  = "won"
      self.winner  = line_winner
    elsif board.all?(&:present?)
      self.status = "draw"
    end
  end

  def find_winning_line
    WIN_LINES.each do |line|
      cells = line.map { |i| board[i] }

      next if cells.any?(&:blank?)
      return cells.first if cells.uniq.one?
    end

    nil
  end
end