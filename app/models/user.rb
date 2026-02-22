class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
          :recoverable, :rememberable, :validatable
    has_many :reservations
    has_one_attached :image

    validates :name, presence: true
    validates :email, presence: true, format: { with: /[@]/, 
    message: "メールアドレスに’@’を含めてください。’×××’の部分に’@’がありません。" 
  }
    validates :password, presence: true, on: :create
end
