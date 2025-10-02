class ConfigurationsController < ApplicationController
  def ios
    render json: {
      settings: {},
      rules: [
        {
          "patterns": [
            "/new$",
            "/edit$"
          ],
          "properties": {
            "context": "modal",
            "pull_to_refresh_enabled": false
          }
        },
        {
          patterns: [
            "session/*",
            "^/notes(?:\\?.*)?$"
          ],
          properties: {
            context: "default",
            pull_to_refresh_enabled: true,
            presentation: "replace"
          }
        }
      ]
    }
  end
end
