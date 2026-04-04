class CreateTeacherProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :teacher_profiles do |t|
      t.string :gender
      t.integer :age
      t.references :teacher, null: false, foreign_key: true

      t.timestamps
    end
  end
end
