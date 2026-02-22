class ReservationsController < ApplicationController
  def index
    @reservations = current_user.reservations
  end

  def new
    @reservation = Reservation.new
  end

  def create
    @reservation = Reservation.new(reservation_params)
    @user = current_user
    @reservation.user_id = @user.id

    @room = Room.find(@reservation.room_id)
    @q = Room.ransack(params[:q])

    if @reservation.save
      redirect_to reservations_index_path
    else
      render :confirm
    end
  end

  def show
  end

  def edit
    @reservation = Reservation.find(params[:id])
  end

  def update
    @reservation = Reservation.find(params[:id])
    @user = current_user
    @reservation.user_id = @user.id



    if @reservation.update(reservation_params)
      flash[:notice] = "再予約が完了しました"
      redirect_to reservations_index_path
    else
      render :exit, status: :unprocessable_entity
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    binding.pry
    @reservation.destroy
    flash[:notice] = "予約を削除しました"
    redirect_to reservations_index_path
  end

  def confirm
    # 予約データを作成（保存はしない）
    @reservation = Reservation.new(reservation_params)
    # ユーザーデータの取得
    @user = current_user
    @reservation.user_id = @user.id

    @room = Room.find(@reservation.room_id)
    @q = Room.ransack(params[:q])

    if @reservation.invalid?
      render "rooms/show", status: :unprocessable_entity
    else
      render :confirm
    end
end

private

def reservation_params
  params.require(:reservation).permit(:room_id, :checkin, :checkout, :people, :user_id, :total_price)
end
end
