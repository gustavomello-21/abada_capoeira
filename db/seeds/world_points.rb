# Núcleos da ABADÁ-Capoeira pelo mundo, para demonstração.
# Fonte: listagens públicas na web (sites dos grupos e diretórios) — conferir
# endereço e telefone com cada grupo antes de usar em produção.
#
# Rodar com: bin/rails runner db/seeds/world_points.rb
world_points = [
  {
    teacher_name: "Mestra Márcia Cigarra",
    phone: "+1 415 206 0650",
    street: "3221 22nd Street", city: "San Francisco", state: "CA", zip_code: "94110",
    country: "Estados Unidos",
    details: "ABADÁ-Capoeira San Francisco. info@abada.org — abada.org"
  },
  {
    teacher_name: "Abadá Capoeira Academy NYC",
    phone: "+1 201 565 3170",
    street: "4 West 43rd Street, #801", city: "New York", state: "NY", zip_code: "10036",
    country: "Estados Unidos"
  },
  {
    teacher_name: "ABADÁ-Capoeira DC (Chantilly)",
    phone: "+1 301 947 5806",
    street: "14119 Mariah Ct", city: "Chantilly", state: "VA", zip_code: "20151",
    country: "Estados Unidos",
    details: "Aulas às quartas e sextas. info@abadadc.org — abadadc.org"
  },
  {
    teacher_name: "ABADÁ-Capoeira Montréal (Gaspé)",
    phone: "+1 438 777 5388",
    street: "5445 Avenue de Gaspé", city: "Montréal", state: "QC", zip_code: "H2T 2A4",
    country: "Canadá",
    details: "Bureau 200"
  },
  {
    teacher_name: "ABADÁ-Capoeira Montréal (Plateau Mont-Royal)",
    phone: "+1 438 885 3196",
    street: "4265 Avenue Papineau", city: "Montréal", state: "QC",
    country: "Canadá"
  }
]

world_points.each do |attrs|
  point = Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) { |p| p.assign_attributes(attrs) }
  puts "#{point.teacher_name}: #{point.geocode_status} (#{point.latitude}, #{point.longitude})"
  sleep 1.1 # respeita o limite de 1 req/s do Nominatim
end

# Hamburgo — endereço e horário informados diretamente (sem telefone).
hamburg = Point.find_or_create_by!(teacher_name: "Instrutor Fumaça") do |p|
  p.street = "Paulinenallee 28"
  p.city = "Hamburg"
  p.state = "Hamburg"
  p.zip_code = "20259"
  p.country = "Alemanha"
  p.details = "Aulas para adultos às segundas-feiras, das 20h às 21h (Montags, Erwachsene)."
end
puts "#{hamburg.teacher_name}: #{hamburg.geocode_status} (#{hamburg.latitude}, #{hamburg.longitude})"

# Burgos (Espanha) — Mestrando Cafuzo. Locais e horários informados diretamente.
burgos_points = [
  {
    teacher_name: "Mestrando Cafuzo (Sala São Bento)",
    street: "Calle Las Infantas 5", city: "Burgos", state: "Burgos", zip_code: "09001", country: "Espanha",
    details: "Colegio Niño Jesús de Burgos · Sala São Bento.\n" \
             "Segundas e quartas: 19h30–20h30 e 20h30–21h30.\n" \
             "Terças e quintas: 21h15–22h15.\n" \
             "Sextas: 20h45–21h45 (turma conjunta).\n" \
             "Sábados: 10h–11h (avançados) e 12h–13h (iniciantes)."
  },
  {
    teacher_name: "Mestrando Cafuzo (Polideportivo de Sotragero)",
    street: "Polideportivo de Sotragero", city: "Sotragero", state: "Burgos", country: "Espanha",
    details: "Segundas 19h (GAP), quartas 19h30 (adultos) e sextas 19h30 (CrossTraining)."
  },
  {
    teacher_name: "Mestrando Cafuzo (Residencia Elite)",
    street: "Residencia Elite", city: "Rabé de las Calzadas", state: "Burgos", country: "Espanha",
    details: "Capoeira para idosos, quintas às 17h (a cada 15 dias)."
  }
]

burgos_points.each do |attrs|
  point = Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) { |p| p.assign_attributes(attrs) }
  puts "#{point.teacher_name}: #{point.geocode_status} (#{point.latitude}, #{point.longitude})"
  sleep 1.1
end

# Cabo Verde — Sal Rei (ilha da Boa Vista). Local e dias informados diretamente.
sal_rei = Point.find_or_create_by!(teacher_name: "Capoeira Sal Rei (OMCV)") do |p|
  p.street = "OMCV"
  p.city = "Sal Rei"
  p.state = "Boa Vista"
  p.country = "Cabo Verde"
  p.details = "Aulas para crianças e adultos, às segundas, quartas e sextas. Local: OMCV."
end
puts "#{sal_rei.teacher_name}: #{sal_rei.geocode_status} (#{sal_rei.latitude}, #{sal_rei.longitude})"

# Belém do Pará (região do Tenoné) — Mestrando Madeira.
# ATENÇÃO: endereços FICTÍCIOS, criados só para popular o mapa na demonstração.
# Remover antes de usar em produção.
belem_points = [
  { teacher_name: "Mestrando Madeira (Tenoné - Núcleo 1)", street: "Avenida Augusto Montenegro", number: "4200" },
  { teacher_name: "Mestrando Madeira (Tenoné - Núcleo 2)", street: "Avenida Tenoné", number: "150" },
  { teacher_name: "Mestrando Madeira (Tenoné - Núcleo 3)", street: "Rua Tenoné", number: "320" }
].map do |attrs|
  attrs.merge(neighborhood: "Tenoné", city: "Belém", state: "PA", country: "Brasil",
              details: "[Dados fictícios para demonstração] Aulas de capoeira com o Mestrando Madeira.")
end

belem_points.each do |attrs|
  point = Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) { |p| p.assign_attributes(attrs) }
  puts "#{point.teacher_name}: #{point.geocode_status} (#{point.latitude}, #{point.longitude})"
  sleep 1.1
end

# África — núcleos FICTÍCIOS, criados só para popular o mapa na demonstração.
# (Não foram encontrados núcleos reais com endereço público.) Remover antes de usar em produção.
africa_points = [
  { teacher_name: "Núcleo Luanda - Ingombota (demonstração)", street: "Avenida 4 de Fevereiro", number: "100", city: "Luanda", state: "Luanda", country: "Angola" },
  { teacher_name: "Núcleo Luanda - Maianga (demonstração)", street: "Rua Rainha Ginga", number: "50", city: "Luanda", state: "Luanda", country: "Angola" },
  { teacher_name: "Núcleo Benguela (demonstração)", street: "Rua Silva Porto", number: "20", city: "Benguela", state: "Benguela", country: "Angola" },
  { teacher_name: "Núcleo Kinshasa (demonstração)", street: "Boulevard du 30 Juin", number: "10", city: "Kinshasa", state: "Kinshasa", country: "República Democrática do Congo" },
  { teacher_name: "Núcleo Lubumbashi (demonstração)", street: "Avenue Lumumba", number: "15", city: "Lubumbashi", state: "Haut-Katanga", country: "República Democrática do Congo" },
  { teacher_name: "Núcleo Brazzaville (demonstração)", street: "Avenue de l'Indépendance", number: "5", city: "Brazzaville", state: "Brazzaville", country: "República do Congo" },
  { teacher_name: "Núcleo Maputo (demonstração)", street: "Avenida Eduardo Mondlane", number: "200", city: "Maputo", state: "Maputo", country: "Moçambique" }
].map { |attrs| attrs.merge(details: "[Dados fictícios para demonstração]") }

africa_points.each do |attrs|
  point = Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) { |p| p.assign_attributes(attrs) }
  puts "#{point.teacher_name}: #{point.geocode_status} (#{point.latitude}, #{point.longitude})"
  sleep 1.1
end

# Nordeste do Brasil — núcleos e nomes FICTÍCIOS, criados só para popular o mapa
# na demonstração (não correspondem a pessoas ou endereços reais).
# Remover antes de usar em produção.
nordeste_points = [
  { teacher_name: "Mestrando Maré",       street: "Avenida Sete de Setembro",        number: "1200", city: "Salvador",    state: "BA" },
  { teacher_name: "Professora Brisa",     street: "Avenida Boa Viagem",              number: "800",  city: "Recife",      state: "PE" },
  { teacher_name: "Mestrando Sertão",     street: "Avenida Beira Mar",               number: "3000", city: "Fortaleza",   state: "CE" },
  { teacher_name: "Professor Cajá",       street: "Avenida Engenheiro Roberto Freire", number: "500", city: "Natal",     state: "RN" },
  { teacher_name: "Instrutora Jandaia",   street: "Avenida Epitácio Pessoa",         number: "700",  city: "João Pessoa", state: "PB" },
  { teacher_name: "Mestrando Coqueiro",   street: "Avenida Álvaro Otacílio",         number: "250",  city: "Maceió",      state: "AL" },
  { teacher_name: "Professor Tucum",      street: "Avenida Santos Dumont",           number: "400",  city: "Aracaju",     state: "SE" },
  { teacher_name: "Mestrando Buriti",     street: "Avenida Litorânea",               number: "100",  city: "São Luís",    state: "MA" },
  { teacher_name: "Professora Carnaúba",  street: "Avenida Frei Serafim",            number: "900",  city: "Teresina",    state: "PI" }
].map do |attrs|
  attrs.merge(country: "Brasil", details: "[Dados fictícios para demonstração]")
end

nordeste_points.each do |attrs|
  point = Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) { |p| p.assign_attributes(attrs) }
  puts "#{point.teacher_name} (#{point.city}): #{point.geocode_status} (#{point.latitude}, #{point.longitude})"
  sleep 1.1
end
