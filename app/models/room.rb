class Room < ApplicationRecord
    has_many :reservations, dependent: :destroy
    
    validates :fee, length: {minimum: 1}

    def self.ransackable_attributes(auth_object = nil)
        ["name", "introduction", "fee", "adress"]
    end

    def self.ransackable_associations(auth_object = nil)
        ["image_attachment", "image_blob"]
    end

    has_one_attached :image
end
