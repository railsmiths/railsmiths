class CreateSpecs < ActiveRecord::Migration[8.0]
  def change
    create_table :specs do |t|
      t.references :project, null: false, foreign_key: true
      t.text :body
      t.string :status
      t.integer :version

      t.timestamps
    end
  end
end
