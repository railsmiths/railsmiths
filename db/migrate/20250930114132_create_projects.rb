class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.references :account, null: false, foreign_key: true
      t.string :name
      t.string :repo_url
      t.string :provider
      t.string :default_base

      t.timestamps
    end
  end
end
