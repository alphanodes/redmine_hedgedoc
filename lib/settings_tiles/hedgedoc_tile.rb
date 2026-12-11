# frozen_string_literal: true

module SettingsTiles
  class HedgedocTile < Base
    key :integration
    label :project_module_hedgedoc
    topic :integrations
    icon 'link'

    setting :hedgedoc_in_menu, type: :enum, values: ['', 'top', 'app'], default: 'top'
    setting :hedgedoc_url, type: :string
  end
end
