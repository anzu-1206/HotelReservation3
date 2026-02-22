class Reservation < ApplicationRecord
    require "date"

    belongs_to :admin
    belongs_to :room, dependent: :destroy

    validates :checkin, presence: true
    validates :checkout, presence: true
    validates :people, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

    validate :checkout_date_cannot_be_in_the_past
    def checkout_date_cannot_be_in_the_past
        return if checkin.blank? || checkout.blank?
        if checkout < checkin
        errors.add(:checkout, "はチェックイン日より前の日付は使えません")
        end
    end

    validate :checkin_day_must_be_from_today_onwards
    def checkin_day_must_be_from_today_onwards
        return if checkin.blank? || checkout.blank?
        if checkin < Date.today
            errors.add(:checkin,"は本日より前の日付は使えません")
        end
    end

    validates_acceptance_of :confirming
    after_validation :check_confirming

    def check_confirming
        errors.delete(:confirming)
        self.confirming = errors.empty? ? '1' : ''
    end

    def nights
        (checkout - checkin).to_i
    end

    def total_price
        room.fee.to_i * nights * people.to_i
    end
end
