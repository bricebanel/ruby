module ForestAdminRails
  class CreateAgent
    def self.setup!
      # Skip Forest Admin setup during asset precompilation
      return if defined?(Rake) && Rake.application.top_level_tasks.any? { |task| task.include?('assets:precompile') }

      database_configuration = Rails.configuration.database_configuration
      datasource = ForestAdminDatasourceActiveRecord::Datasource.new(database_configuration[Rails.env])

      @create_agent = ForestAdminAgent::Builder::AgentFactory.instance.add_datasource(datasource)
      customize
      @create_agent.build
    rescue => e
      # Log error but don't fail the initialization
      Rails.logger.error("Forest Admin initialization failed: #{e.message}")
      nil
    end

    def self.customize
      # @create_agent.add_datasource....
    end
  end
end
