module ForestAdminRails
  class CreateAgent
    def self.setup!
      database_configuration = Rails.configuration.database_configuration
      datasource = ForestAdminDatasourceActiveRecord::Datasource.new(database_configuration[Rails.env])

      @create_agent = ForestAdminAgent::Builder::AgentFactory.instance.add_datasource(datasource)
      customize
      @create_agent.build
    rescue => e
      # Log error with full backtrace
      Rails.logger.error("Forest Admin initialization failed: #{e.class} - #{e.message}")
      Rails.logger.error(e.backtrace.join("\n"))

      # Re-raise in development/debug mode to see the actual error
      raise e if Rails.env.development? || ENV['DEBUG_MODE'] == 'true'
      nil
    end

    def self.customize
      # @create_agent.add_datasource....
    end
  end
end
