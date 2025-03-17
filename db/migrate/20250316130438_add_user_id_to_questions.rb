class AddUserIdToQuestions < ActiveRecord::Migration[8.0]
  def change
    add_reference :questions, :user, null: false, foreign_key: true, default: 2
  end
end
