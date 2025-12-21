class AddCommentToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :comment, :text
  end
end
