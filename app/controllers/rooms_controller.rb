class RoomsController < ApplicationController
  before_action :search

  def index
  end

  def new
    @room = Room.new
  end

  def create
    @room = Room.new(params.require(:room).permit(:name, :introduction, :fee, :adress, :image))
    if @room.save
      flash[:notice] = "施設を新規登録しました"
      redirect_to rooms_rooms_path
    else
      render "new", status: :unprocessable_entity
    end
  end

  def show
    @room = Room.find_by(id: params[:id])
    @reservation = Reservation.new
  end

  def edit  
    @room = Room.find_by(id: params[:id])
  end

  def update
    @room = Room.find_by(id: params[:id])
    if @room.update(params.require(:room).permit(:name, :introduction, :fee, :adres, :image))
      flash[:notice] = "「#{@room.id}」の情報を更新しました"
      redirect_to rooms_rooms_path
    else
      puts @room.errors.full_messages
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    binding.pry
    @room = Room.find(params[:id])
    @room.destroy
    flash[:notice] = "スケジュールを削除しました"
    redirect_to rooms_index_path
  end




  def search_for
  end

  def rooms
    @rooms = Room.all
  end

  def search
    @q = Room.ransack(params[:q])
    @room = @q.result(distinct: true)
  end

end
