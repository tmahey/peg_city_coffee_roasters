ActiveAdmin.register Product do
  permit_params :title, :description, :price, :on_sale, :sale_price, :stock_quantity, :category_id, :image, tag_ids: []

  index do
    selectable_column
    id_column
    column :image do |product|
      image_tag product.thumbnail_variant, size: "50x50" if product.image.attached?
    end
    column :title
    column :category
    column :price do |product|
      number_to_currency(product.price)
    end
    column :on_sale
    column :stock_quantity
    actions
  end

  filter :title
  filter :category
  filter :on_sale
  filter :price
  filter :tags

  show do
    attributes_table do
      row :id
      row :title
      row :category
      row :description
      row :price
      row :on_sale
      row :sale_price
      row :stock_quantity
      row :tags do |product|
        product.tags.map(&:name).join(", ")
      end
      row :image do |product|
        image_tag product.thumbnail_variant if product.image.attached?
      end
    end
  end

  form do |f|
    f.inputs "Product Details" do
      f.input :category
      f.input :title
      f.input :description
      f.input :price
      f.input :on_sale
      f.input :sale_price
      f.input :stock_quantity
      f.input :tags, as: :check_boxes
      f.input :image, as: :file, hint: (f.object.image.attached? ? image_tag(f.object.thumbnail_variant) : "No image uploaded")
    end
    f.actions
  end
end
