class CreateTrainers < ActiveRecord::Migration[8.1]
  def change
    create_table :trainers do |t|
      t.string :name
      t.string :hometown
      t.integer :badge_count

      t.timestamps
    end
  end
end
