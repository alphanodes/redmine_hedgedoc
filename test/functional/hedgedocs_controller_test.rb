# frozen_string_literal: true

require File.expand_path '../../test_helper', __FILE__

class HedgedocsControllerTest < RedmineHedgedoc::ControllerTest
  fixtures :all

  def setup
    prepare_tests

    Setting.default_language = 'en'
    User.current = nil
  end

  def test_show
    @request.session[:user_id] = 2
    get :show

    assert_response :success
    assert_select 'a', html: /New HedgeDoc pad/
  end

  # Core marks an entry whose name is the menu item of the controller
  def test_show_selects_hedgedoc_in_top_menu
    @request.session[:user_id] = 2

    with_plugin_settings 'redmine_hedgedoc', hedgedoc_in_menu: 'top' do
      get :show

      assert_response :success
      assert_top_menu 'a.hedgedocs.selected[href="/hedgedoc"]', count: 1
    end
  end

  # The project jump box hands the menu item of the page to the chosen project,
  # which opens the entry of that name in its menu
  def test_menu_item_is_an_entry_of_the_project_menu
    @request.session[:user_id] = 2
    get :show

    assert_includes Redmine::MenuManager.items(:project_menu).children.map(&:name), @controller.current_menu_item
  end

  def test_show_in_project
    @request.session[:user_id] = 2
    get :show,
        params: { project_id: 1 }

    assert_response :success
    assert_include 'eCookbook', response.body
    assert_select '#main-menu a.hedgedocs.selected', count: 1
    assert_select 'a', html: /New HedgeDoc pad/
  end

  def test_no_access_to_show_with_inactive_module
    @request.session[:user_id] = 2
    get :show,
        params: { project_id: 3 }

    assert_response :forbidden
  end

  def test_show_requires_logon
    @request.session[:user_id] = nil
    get :show

    assert_response :redirect
  end

  def test_no_access_to_show_without_permission
    @request.session[:user_id] = 7
    get :show

    assert_response :forbidden
  end
end
