module Users
  class MagicLinksController < Devise::MagicLinksController
    layout "auth"
  end
end
