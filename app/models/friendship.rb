class Friendship < ApplicationRecord
  belongs_to :user
  belongs_to :friend, class_name: 'User'

  validate :not_self

  private

  def not_self
    if user_id == friend_id
      errors.add(:friend, "can't be yourself")
    end
  end
end
