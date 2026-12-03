class CategoriesController < ApplicationController
  def show
    @category = Category.find(params[:id])
    @products = @category.products.includes(:tags, image_attachment: :blob).order(:title).page(params[:page]).per(12)
    @breadcrumbs = [
      { name: "Home", path: root_path },
      { name: @category.name, path: nil }
    ]
  end
end
