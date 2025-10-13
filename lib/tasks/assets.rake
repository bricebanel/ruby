# Override assets:precompile to skip environment loading if SKIP_FOREST_INIT is set
if ENV['SKIP_FOREST_INIT'] == 'true'
  Rake::Task["assets:precompile"].clear_prerequisites
  Rake::Task["assets:precompile"].enhance do
    # Propshaft doesn't need precompilation, just skip this task
    puts "Skipping asset precompilation (SKIP_FOREST_INIT=true)"
  end
end
