class CreateHomiks < ActiveRecord::Migration[8.1]
  def change
    create_table :homiks do |t|
      t.string :imie
      t.integer :wiek
      t.string :kolor
      t.text :opis

      t.timestamps
    end
  end
end
