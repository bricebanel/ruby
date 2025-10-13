# Skip Forest Admin initialization during asset precompilation
unless ENV['SKIP_FOREST_INIT'] == 'true' || defined?(::Rake)
  ForestAdminRails.configure do |config|
    config.auth_secret = ENV['FOREST_AUTH_SECRET'] || '9e4cca1d46e9e4681b77f22c0f52d375725b3863'
    config.env_secret = ENV['FOREST_ENV_SECRET'] || '4b083869ed315b1a66e417896598f8ee26c18f0d6f8b59ece23b67fc57eec824'
  end
end
