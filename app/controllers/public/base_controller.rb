module Public
  class BaseController < ApplicationController
    layout "public"

    skip_after_action :verify_authorized, raise: false
    skip_after_action :verify_policy_scoped, raise: false
  end
end
