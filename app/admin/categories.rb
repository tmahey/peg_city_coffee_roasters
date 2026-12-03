ActiveAdmin.register Category do
  permit_params :name, :description

  filter :name
  filter :description
end
