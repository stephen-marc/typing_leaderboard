class CreateMeasurements < ActiveRecord::Migration[8.0]
  def change
    create_table :measurements, id: :uuid do |t|
      t.references :contestant, null: false, foreign_key: true, type: :uuid
      t.string :layout, null: false
      t.integer :speed_wpm, null: false
      t.float :accuracy, null: false
      t.integer :performance, null: false
      t.timestamp :measured_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }

      t.timestamps
    end
  end
end
