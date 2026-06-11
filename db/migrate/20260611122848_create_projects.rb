class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name
      t.text :description
      t.string :status
      # t.references :manager, null: false, foreign_key: true
      t.references :manager, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end
