class Product < ApplicationRecord
  belongs_to :category
  has_many :product_tags, dependent: :destroy
  has_many :tags, through: :product_tags
  has_many :order_items, dependent: :restrict_with_error
  has_many :orders, through: :order_items
  has_one_attached :image

  validates :title, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0.01 }
  validates :sale_price, numericality: { greater_than_or_equal_to: 0.01 }, allow_nil: true
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  scope :on_sale_filter, -> { where(on_sale: true) }
  scope :new_arrivals, -> { where("created_at >= ?", 3.days.ago) }
  scope :recently_updated, -> { where("updated_at >= ? AND created_at < ?", 3.days.ago, 3.days.ago) }
  scope :search_by_keyword, lambda { |keyword|
    return all if keyword.blank?

    term = "%#{sanitize_sql_like(keyword.strip)}%"
    where("title LIKE :term OR description LIKE :term", term: term)
  }

  def effective_price
    on_sale && sale_price.present? ? sale_price : price
  end

  def thumbnail_variant
    image.variant(resize_to_limit: [ 300, 300 ])
  end

  def large_variant
    image.variant(resize_to_limit: [ 800, 800 ])
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[category_id created_at description id on_sale price sale_price stock_quantity title updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[category product_tags tags]
  end
end
