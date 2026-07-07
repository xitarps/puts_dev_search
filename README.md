# README

Gemfile:
```
gem 'searchkick'
# gem 'elasticsearch', '~> 8.0'
gem 'opensearch-ruby'
gem 'faker
```


initializer(searchkick.rb):
```
ENV["OPENSEARCH_URL"] = "https://admin:Batata123!@localhost:9200"

# Configure o cliente interno (Faraday/Elasticsearch) para ignorar o certificado autoassinado em ambiente de desenvolvimento
Searchkick.client_options = {
  transport_options: {
    ssl: { verify: false } # Permite o uso do certificado HTTPS de teste gerado pelo Docker
  }
}
```
Na Model:
```
searchkick callbacks: false # :queue :async
# desativando os callbacks, podemos ter controle fino de quando indexar para o opensearch
```

seed.rb:
```
puts 'Seeding movies...'

10.times do
  Movie.create!(
    title: Faker::Movie.title,
    description: Faker::Lorem.paragraph(sentence_count: 3),
    release_date: Faker::Date.between(from: '1900-01-01', to: Date.today),
    rating: Faker::Number.between(from: 1.0, to: 10.0).round(1)
  )
end

Movie.reindex # Reindex all movies after seeding

puts 'Seeding completed.'
```

Criação simples de container com opensearch:
```
docker run -d --name opensearch --network host \
-e "discovery.type=single-node" \
-e "OPENSEARCH_INITIAL_ADMIN_PASSWORD=SuaSenhaForteAqui123!" \
-e "OPENSEARCH_JAVA_OPTS=-Xms512m -Xmx512m" \
-e cluster.routing.allocation.disk.threshold_enabled=false  \
opensearchproject/opensearch:2.19.6
```

O opensearch pode fechar sozinho caso encontre problemasde memoria
logo, podemos configurar o tamanho do segmento de memoria virtual do sistema para evitar isso,
rode no linux:

```
sudo sysctl -w vm.max_map_count=262144
```

ou insira essa linha no arquivo para persistir mesmo apor reiniicar a maquina:
arquivo:
```
sudo vim /etc/sysctl.conf
```

linha:
```
vm.max_map_count=262144
```

Gemfile:
```
gem 'searchkick'
# gem 'elasticsearch', '~> 8.0'
gem 'opensearch-ruby'
gem 'faker'
```

exemplos de uso e codigos:

```
Movie.search('forst', fields: [:title, :description], misspellings: { distance: 2 }, where: { rating: { gte: 7.0 } })

Movie.where("movies.title ILIKE :q", q: '%brian%').count

rake searchkick:reindex CLASS=Movie
Movie.reindex
```

links uteis:

https://opensearch.org/

https://aws.amazon.com/pt/what-is/opensearch/

https://github.com/opensearch-project/opensearch-ruby

https://github.com/ankane/searchkick

https://medium.com/@FrankGoortani/opensearch-vs-elasticsearch-a-comprehensive-comparison-in-2025-aff5a8533422

