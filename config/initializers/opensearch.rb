ENV["OPENSEARCH_URL"] = "https://admin:Batata123!@localhost:9200"

Searchkick.client_options = {
  transport_options: {
    ssl: { verify: false } # Permite o uso do certificado HTTPS de teste gerado pelo Docker
  }
}
