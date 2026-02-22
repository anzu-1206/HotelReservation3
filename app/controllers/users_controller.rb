class UsersController < ApplicationController
  def index
  end

  def new
    @user = User.all
  end

  def create
    @user = User.new(params.require(:user).permit(:name, :email, :password))
    if @user.save
      flash[:notice] = "ユーザーを新規登録しました"
      redirect_to :back
    else
      render "new", status: :unprocessable_entity
    end
  end

  def show
    @user = User.find_by(id: params[:id])
  end

  def edit
    @user = User.find_by(id: params[:id])
  end

  def update
    @user = current_user
    if @user.update(params.require(:user).permit(:name, :email, :password))
      flash[:notice] = "「#{@user.id}」の情報を更新しました"
      redirect_to users_account_setting_path
    else
      puts @user.errors.full_messages
      render "users/account_setting", status: :unprocessable_entity
    end
  end

  def destroy
    log_out if logged_in?
    redirect_to rooms_index_path, notice: 'ログアウトしました。'
  end


  def account_setting
  end


end
