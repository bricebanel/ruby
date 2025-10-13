# Debug mode for Forest Admin errors
if ENV['DEBUG_MODE'] == 'true'
  Rails.application.config.after_initialize do
    if defined?(ForestAdminRails)
      Rails.logger.info "Forest Admin Debug Mode Enabled"
      Rails.logger.info "Forest Admin Auth Secret: #{ENV['FOREST_AUTH_SECRET'] ? 'SET' : 'NOT SET'}"
      Rails.logger.info "Forest Admin Env Secret: #{ENV['FOREST_ENV_SECRET'] ? 'SET' : 'NOT SET'}"

      # Add error logging to Forest Admin controller
      if defined?(ForestAdminRails::ForestController)
        ForestAdminRails::ForestController.class_eval do
          rescue_from StandardError do |exception|
            Rails.logger.error "Forest Admin Error: #{exception.class} - #{exception.message}"
            Rails.logger.error exception.backtrace.join("\n")

            render json: {
              error: exception.message,
              backtrace: exception.backtrace.first(10)
            }, status: 500
          end
        end
      end
    end
  end
end
