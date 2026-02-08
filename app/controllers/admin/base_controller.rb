module Admin
  class BaseController < ApplicationController
    before_action :http_basic_authenticate

    private

    def http_basic_authenticate
      username = ENV.fetch("ADMIN_USERNAME", nil)
      password = ENV.fetch("ADMIN_PASSWORD", nil)

      return head :unauthorized if username.blank? || password.blank?

      authenticate_or_request_with_http_basic("Admin") do |u, p|
        ActiveSupport::SecurityUtils.secure_compare(u, username) &
          ActiveSupport::SecurityUtils.secure_compare(p, password)
      end
    end
  end
end
