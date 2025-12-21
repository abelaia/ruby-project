class OrderMailer < ApplicationMailer
  default from: 'info@storyoffurn.ru'
  
  def order_confirmation(order)
    @order = order
    @user = order.user
    
    mail(
      to: @user.email,
      subject: "Подтверждение заказа ##{@order.id} в Story Of Furn"
    )
  end
  
  def admin_order_notification(order)
    @order = order
    @user = order.user
    
    mail(
      to: 'facemag1234@gmail.com',
      subject: "Новый заказ ##{@order.id}"
    )
  end
end