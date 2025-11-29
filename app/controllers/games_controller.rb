class GamesController < ApplicationController
  before_action :set_game, only: [:show, :move, :reset]

  def index
    @games = Game.order(created_at: :desc)
    @game = Game.new
  end

  def create
    @game = Game.create
    redirect_to game_path(@game)
  end

  def show
  end

  # POST /games/:id/move
  # expects params[:index] (0..8)
  def move
    idx = params[:index].to_i
    if @game.make_move(idx)
      flash[:notice] = "Move made."
    else
      flash[:alert] = "Invalid move."
    end
    redirect_to game_path(@game)
  end

  def reset
    @game.reset!
    redirect_to game_path(@game)
  end

  def clear
    Game.delete_all
    redirect_to root_path, notice: 'History cleared.'
  end

  private

  def set_game
    @game = Game.find(params[:id])
  end
end
