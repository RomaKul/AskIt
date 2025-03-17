class RemoveDefaultUserIdFromQuestionsAnswers < ActiveRecord::Migration[8.0]
  def change
    change_column_default :questions, :user_id, from: 2, to: nil
    change_column_default :answers, :user_id, from: 2, to: nil
  end
end
