class CreateMainImages < ActiveRecord::Migration[7.0]
  def change
    create_table :main_images do |t|
      t.string :image_path
      t.references :site, foreign_key: true

      t.timestamps
    end
  end
end
