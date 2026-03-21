# config/initializers/prometheus.rb

require 'prometheus_exporter/client'

# Fetch from environment (no hardcoding)
exporter_host = ENV.fetch("PROMETHEUS_EXPORTER_HOST")
exporter_port = ENV.fetch("PROMETHEUS_EXPORTER_PORT", 9394)

# Configure global client
PrometheusExporter::Client.default = PrometheusExporter::Client.new(
  host: exporter_host,
  port: exporter_port
)