# frozen_string_literal: true

require File.expand_path '../../test_helper', __FILE__

# The tiles of HedgeDoc on the page of extended settings (additionals tests how
# the page stores them)
class HedgedocExtendedSettingsTest < RedmineHedgedoc::ControllerTest
  fixtures :all

  def setup
    @controller = AdditionalsSettingsController.new
    User.current = nil
    @request.session[:user_id] = 1 # admin
  end

  def test_tiles_by_topic
    get :index

    assert_response :success
    { 'integration' => :label_integrations }.each do |key, topic|
      assert_select '.additionals-tiles-group', text: /#{I18n.t topic}/ do
        assert_select 'a.additionals-tile[href=?]', "/admin/extended_settings/redmine_hedgedoc/#{key}"
      end
    end
  end

  def test_url_field_on_its_tile
    get :show, params: { plugin_id: 'redmine_hedgedoc', id: 'integration' }

    assert_response :success
    assert_select 'input#settings_hedgedoc_url'
  end

  def test_tiles_declare_their_fields
    assert_settings_tiles_declare_their_fields 'redmine_hedgedoc'
  end
end
