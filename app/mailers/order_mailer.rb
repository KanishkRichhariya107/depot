class OrderMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.received.subject
  #
  def received(order)
    @order = order
    @line_items = @order.line_items.includes(product: { image_attachments: :blob })
    @inline_keys = {}
    @line_items.each do |item|
      first, *rest = item.product.image.to_a
      next unless first

      key = "product-#{item.product_id}-#{first.filename}"
      attachments.inline[key] = { mime_type: first.content_type, content: first.download }
      @inline_keys[item.id] = key
      rest.each do |img|
        attachments["product-#{item.product_id}-#{img.filename}"] = { mime_type: img.content_type, content: img.download }
      end
    end
    locale = order.user ? User.languages[order.user.language] : I18n.default_locale
    I18n.with_locale(locale) do
      mail to: order.email
    end
  end

  def summary(user)
    @user = user
    @orders = @user.orders.includes(line_items: :product).order(created_at: :desc)
    @total_amount = @orders.sum { |order| order.line_items.sum(&:total_price) }
    I18n.with_locale(User.languages[@user.language]) do
      mail to: @user.email_address
    end
  end

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.shipped.subject
  #
  def shipped(order)
    @order = order
    mail to: order.email, subject: "Pragmatic Store Order Shipped"
  end
end
