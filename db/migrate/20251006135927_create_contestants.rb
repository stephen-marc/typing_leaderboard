class CreateContestants < ActiveRecord::Migration[8.0]
  def change
    create_table :contestants, id: :uuid do |t|
      t.string :name

      t.timestamps
    end
  end
end
