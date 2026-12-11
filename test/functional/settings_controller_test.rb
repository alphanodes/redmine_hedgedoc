# frozen_string_literal: true

require File.expand_path '../../test_helper', __FILE__

class SettingsControllerTest < RedmineHedgedoc::ControllerTest
  fixtures :all

  def setup
    @controller = SettingsController.new
    User.current = nil
    @request.session[:user_id] = 1 # admin
  end

  # The settings of HedgeDoc are extended settings, its plugin settings of
  # Redmine are no longer read
  def test_plugin_settings_lead_to_the_extended_settings
    get :plugin, params: { id: 'redmine_hedgedoc' }

    assert_redirected_to '/admin/extended_settings?plugin=redmine_hedgedoc'
  end
end
