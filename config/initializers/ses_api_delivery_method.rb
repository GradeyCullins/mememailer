require Rails.root.join("lib/ses_api_delivery_method")

ActionMailer::Base.add_delivery_method :ses_api, SesApiDeliveryMethod
