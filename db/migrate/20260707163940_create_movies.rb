class CreateMovies < ActiveRecord::Migration[7.1]
  def change
    create_table :movies do |t|
      t.string :title
      t.text :description
      t.datetime :release_date
      t.integer :rating

      t.timestamps
    end
  end
end
