class CreateCoreLearningTables < ActiveRecord::Migration[8.1]
  def change
    create_enum :gender_type, %w[male female other]
    create_enum :occupation_type, %w[student service business other]
    create_enum :progress_status_type, %w[in_progress skipped completed]

    create_table :users do |t|
      t.string :first_name
      t.string :last_name
      t.string :username, null: false
      t.string :email, null: false
      t.date :date_of_birth
      t.enum :gender, enum_type: "gender_type", null: false
      t.enum :occupation, enum_type: "occupation_type", null: false
      t.string :password_digest, null: false
      t.timestamps
    end

    create_table :learning_modules do |t|
      t.string :name, null: false
      t.string :key, null: false
      t.text :description
      t.integer :order_index, null: false
      t.timestamps
    end

    create_table :chapters do |t|
      t.string :name, null: false
      t.string :key, null: false
      t.text :description
      t.references :learning_module, null: false, foreign_key: true
      t.integer :order_index, null: false
      t.timestamps
    end

    create_table :tests do |t|
      t.string :name, null: false
      t.references :testable, polymorphic: true, null: false
      t.timestamps
    end

    create_table :questions do |t|
      t.text :content, null: false
      t.string :option_1
      t.string :option_2
      t.string :option_3
      t.string :option_4
      t.integer :correct_option, null: false
      t.timestamps
    end

    create_table :test_questions do |t|
      t.references :test, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true
      t.timestamps
    end

    create_table :user_answers do |t|
      t.references :user, null: false, foreign_key: true
      t.references :test_question, null: false, foreign_key: true
      t.integer :answer, null: false
      t.timestamps
    end

    create_table :user_chapter_progress do |t|
      t.references :user, null: false, foreign_key: true
      t.references :chapter, null: false, foreign_key: true
      t.enum :status, enum_type: "progress_status_type", null: false, default: "in_progress"
      t.integer :obtained_marks
      t.integer :total_marks
      t.timestamp :started_at
      t.timestamp :completed_at
      t.timestamps
    end

    create_table :user_module_progress do |t|
      t.references :user, null: false, foreign_key: true
      t.references :learning_module, null: false, foreign_key: true
      t.enum :status, enum_type: "progress_status_type", null: false, default: "in_progress"
      t.integer :obtained_marks
      t.integer :total_marks
      t.timestamp :started_at
      t.timestamp :completed_at
      t.timestamps
    end

    add_index :users, :username, unique: true
    add_index :users, :email, unique: true
    add_index :learning_modules, :order_index, unique: true
    add_index :chapters, :order_index, unique: true
    add_index :tests, :name, unique: true
  end
end
