class CommentDecorator < ApplicationDecorator
  delegate_all
  decorates_association :user

  def formatted_created_at
    l created_at, format: :long
  end

  def for?(commentable)
    commentable = commentable.object if commentable.decorated?
    commentable == self.commentable
  end
end
