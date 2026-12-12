# Núcleos pelo mundo para demonstração, com coordenadas fixas (sem depender do geocodificador).
# ATENÇÃO: os que têm "[Dados fictícios para demonstração]" ou "(demonstração)" são FICTÍCIOS —
# remover antes de usar em produção. Os demais vieram de listagens públicas e devem ser conferidos.
#
# Rodar com: bin/rails runner db/seeds/world_points.rb
world_points = [
  {:teacher_name=>"Mestra Márcia Cigarra", :phone=>"+1 415 206 0650", :street=>"3221 22nd Street", :city=>"San Francisco", :state=>"CA", :zip_code=>"94110", :country=>"Estados Unidos", :details=>"ABADÁ-Capoeira San Francisco. info@abada.org — abada.org", :latitude=>37.755314, :longitude=>-122.419318},
  {:teacher_name=>"Abadá Capoeira Academy NYC", :phone=>"+1 201 565 3170", :street=>"4 West 43rd Street, #801", :city=>"New York", :state=>"NY", :zip_code=>"10036", :country=>"Estados Unidos", :latitude=>40.754276, :longitude=>-73.981292},
  {:teacher_name=>"ABADÁ-Capoeira DC (Chantilly)", :phone=>"+1 301 947 5806", :street=>"14119 Mariah Ct", :city=>"Chantilly", :state=>"VA", :zip_code=>"20151", :country=>"Estados Unidos", :details=>"Aulas às quartas e sextas. info@abadadc.org — abadadc.org", :latitude=>38.883748, :longitude=>-77.435959},
  {:teacher_name=>"ABADÁ-Capoeira Montréal (Gaspé)", :phone=>"+1 438 777 5388", :street=>"5445 Avenue de Gaspé", :city=>"Montréal", :state=>"QC", :zip_code=>"H2T 2A4", :country=>"Canadá", :details=>"Bureau 200", :latitude=>45.527188, :longitude=>-73.595638},
  {:teacher_name=>"ABADÁ-Capoeira Montréal (Plateau Mont-Royal)", :phone=>"+1 438 885 3196", :street=>"4265 Avenue Papineau", :city=>"Montréal", :state=>"QC", :country=>"Canadá", :latitude=>45.531451, :longitude=>-73.570462},
  {:teacher_name=>"Instrutor Fumaça", :street=>"Paulinenallee 28", :city=>"Hamburg", :state=>"Hamburg", :zip_code=>"20259", :country=>"Alemanha", :details=>"Aulas para adultos às segundas-feiras, das 20h às 21h (Montags, Erwachsene).", :latitude=>53.569338, :longitude=>9.951749},
  {:teacher_name=>"Mestrando Cafuzo (Sala São Bento)", :street=>"Calle Las Infantas 5", :city=>"Burgos", :state=>"Burgos", :zip_code=>"09001", :country=>"Espanha", :details=>"Colegio Niño Jesús de Burgos · Sala São Bento.\nSegundas e quartas: 19h30–20h30 e 20h30–21h30.\nTerças e quintas: 21h15–22h15.\nSextas: 20h45–21h45 (turma conjunta).\nSábados: 10h–11h (avançados) e 12h–13h (iniciantes).", :latitude=>42.336534, :longitude=>-3.724792},
  {:teacher_name=>"Mestrando Cafuzo (Polideportivo de Sotragero)", :street=>"Polideportivo de Sotragero", :city=>"Sotragero", :state=>"Burgos", :country=>"Espanha", :details=>"Segundas 19h (GAP), quartas 19h30 (adultos) e sextas 19h30 (CrossTraining).", :latitude=>42.409967, :longitude=>-3.71275},
  {:teacher_name=>"Mestrando Cafuzo (Residencia Elite)", :street=>"Residencia Elite", :city=>"Rabé de las Calzadas", :state=>"Burgos", :country=>"Espanha", :details=>"Capoeira para idosos, quintas às 17h (a cada 15 dias).", :latitude=>42.338428, :longitude=>-3.832878},
  {:teacher_name=>"Capoeira Sal Rei (OMCV)", :street=>"OMCV", :city=>"Sal Rei", :state=>"Boa Vista", :country=>"Cabo Verde", :details=>"Aulas para crianças e adultos, às segundas, quartas e sextas. Local: OMCV.", :latitude=>16.175975, :longitude=>-22.916977},
  {:teacher_name=>"Mestrando Madeira (Tenoné - Núcleo 1)", :street=>"Avenida Augusto Montenegro", :number=>"4200", :neighborhood=>"Tenoné", :city=>"Belém", :state=>"PA", :country=>"Brasil", :details=>"[Dados fictícios para demonstração] Aulas de capoeira com o Mestrando Madeira.", :latitude=>-1.312225, :longitude=>-48.457091},
  {:teacher_name=>"Mestrando Madeira (Tenoné - Núcleo 2)", :street=>"Avenida Tenoné", :number=>"150", :neighborhood=>"Tenoné", :city=>"Belém", :state=>"PA", :country=>"Brasil", :details=>"[Dados fictícios para demonstração] Aulas de capoeira com o Mestrando Madeira.", :latitude=>-1.325618, :longitude=>-48.429915},
  {:teacher_name=>"Mestrando Madeira (Tenoné - Núcleo 3)", :street=>"Rua Tenoné", :number=>"320", :neighborhood=>"Tenoné", :city=>"Belém", :state=>"PA", :country=>"Brasil", :details=>"[Dados fictícios para demonstração] Aulas de capoeira com o Mestrando Madeira.", :latitude=>-1.315033, :longitude=>-48.43892},
  {:teacher_name=>"Núcleo Luanda - Ingombota (demonstração)", :street=>"Avenida 4 de Fevereiro", :number=>"100", :city=>"Luanda", :state=>"Luanda", :country=>"Angola", :details=>"[Dados fictícios para demonstração]", :latitude=>-8.809307, :longitude=>13.235778},
  {:teacher_name=>"Núcleo Luanda - Maianga (demonstração)", :street=>"Rua Rainha Ginga", :number=>"50", :city=>"Luanda", :state=>"Luanda", :country=>"Angola", :details=>"[Dados fictícios para demonstração]", :latitude=>-8.812136, :longitude=>13.227342},
  {:teacher_name=>"Núcleo Benguela (demonstração)", :street=>"Rua Silva Porto", :number=>"20", :city=>"Benguela", :state=>"Benguela", :country=>"Angola", :details=>"[Dados fictícios para demonstração]", :latitude=>-12.583113, :longitude=>13.410605},
  {:teacher_name=>"Núcleo Kinshasa (demonstração)", :street=>"Boulevard du 30 Juin", :number=>"10", :city=>"Kinshasa", :state=>"Kinshasa", :country=>"República Democrática do Congo", :details=>"[Dados fictícios para demonstração]", :latitude=>-4.305737, :longitude=>15.302001},
  {:teacher_name=>"Núcleo Lubumbashi (demonstração)", :street=>"Avenue Lumumba", :number=>"15", :city=>"Lubumbashi", :state=>"Haut-Katanga", :country=>"República Democrática do Congo", :details=>"[Dados fictícios para demonstração]", :latitude=>-11.651236, :longitude=>27.486753},
  {:teacher_name=>"Núcleo Brazzaville (demonstração)", :street=>"Avenue de l'Indépendance", :number=>"5", :city=>"Brazzaville", :state=>"Brazzaville", :country=>"República do Congo", :details=>"[Dados fictícios para demonstração]", :latitude=>-4.271805, :longitude=>15.283364},
  {:teacher_name=>"Núcleo Maputo (demonstração)", :street=>"Avenida Eduardo Mondlane", :number=>"200", :city=>"Maputo", :state=>"Maputo", :country=>"Moçambique", :details=>"[Dados fictícios para demonstração]", :latitude=>-25.959057, :longitude=>32.566953},
  {:teacher_name=>"Mestrando Maré", :street=>"Avenida Sete de Setembro", :number=>"1200", :city=>"Salvador", :state=>"BA", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-12.982991, :longitude=>-38.515488},
  {:teacher_name=>"Professora Brisa", :street=>"Avenida Boa Viagem", :number=>"800", :city=>"Recife", :state=>"PE", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-8.136093, :longitude=>-34.901615},
  {:teacher_name=>"Mestrando Sertão", :street=>"Avenida Beira Mar", :number=>"3000", :city=>"Fortaleza", :state=>"CE", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-3.720087, :longitude=>-38.512282},
  {:teacher_name=>"Professor Cajá", :street=>"Avenida Engenheiro Roberto Freire", :number=>"500", :city=>"Natal", :state=>"RN", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-5.873886, :longitude=>-35.179338},
  {:teacher_name=>"Instrutora Jandaia", :street=>"Avenida Epitácio Pessoa", :number=>"700", :city=>"João Pessoa", :state=>"PB", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-7.119585, :longitude=>-34.833438},
  {:teacher_name=>"Mestrando Coqueiro", :street=>"Avenida Álvaro Otacílio", :number=>"250", :city=>"Maceió", :state=>"AL", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-9.652158, :longitude=>-35.699028},
  {:teacher_name=>"Professor Tucum", :street=>"Avenida Santos Dumont", :number=>"400", :city=>"Aracaju", :state=>"SE", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-10.994248, :longitude=>-37.052624},
  {:teacher_name=>"Mestrando Buriti", :street=>"Avenida Litorânea", :number=>"100", :city=>"São Luís", :state=>"MA", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-2.483616, :longitude=>-44.255439},
  {:teacher_name=>"Professora Carnaúba", :street=>"Avenida Frei Serafim", :number=>"900", :city=>"Teresina", :state=>"PI", :country=>"Brasil", :details=>"[Dados fictícios para demonstração]", :latitude=>-5.085941, :longitude=>-42.801578}
]

world_points.each do |attrs|
  Point.find_or_create_by!(teacher_name: attrs[:teacher_name]) do |point|
    point.assign_attributes(attrs)
    point.skip_geocoding = true
  end
end
