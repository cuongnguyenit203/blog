class Post < ApplicationRecord
  before_validation :normalize_title
  validates :title, presence: true
  validates :content, presence: true

  private
  def normalize_title 
    self.title = title.strip.titleize if title.present?
  end
end
