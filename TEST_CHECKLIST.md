# 🧪 Checklist de Testes - Módulos de Avaliações e Histórico

## 1️⃣ Testes do Módulo de Avaliações

### UI - Rating Submission Page
- [ ] Página abre com avatar, nome e foto do usuário
- [ ] Seletor de 5 estrelas funciona ao clicar
- [ ] Rótulo de avaliação muda de cor e texto ao selecionar
  - [ ] 0 estrelas: nenhuma exibição
  - [ ] 1-3 estrelas: vermelho/laranja "Ruim"/"Aceitável"
  - [ ] 4 estrelas: verde "Muito Bom"
  - [ ] 5 estrelas: verde claro "Excelente"
- [ ] Comentário é obrigatório para < 4 estrelas
- [ ] Comentário é opcional para >= 4 estrelas
- [ ] Máximo 500 caracteres no comentário
- [ ] Tags são selecionáveis (toggle)
- [ ] Múltiplas tags podem ser selecionadas
- [ ] Botão "Enviar" fica disabled enquanto enviando
- [ ] Mensagem de sucesso aparece após envio
- [ ] Página fecha automaticamente 1.5s após sucesso
- [ ] Validações funcionam (erro sem estrela, erro sem comentário)

### UI - User Profile With Ratings Page
- [ ] Avatar, nome e tipo do usuário aparecem no topo
- [ ] Aba "Estatísticas" mostra:
  - [ ] Avaliação média com até 2 casas decimais
  - [ ] Total de avaliações
  - [ ] Barra de progresso visual
  - [ ] Rótulo de status (Excelente/Muito Bom/Bom/Aceitável/Ruim)
  - [ ] Distribuição de 5 estrelas em progresso bars
  - [ ] Porcentagem para cada estrela
  - [ ] Tags mais frequentes
- [ ] Aba "Avaliações" mostra:
  - [ ] Lista de todas as avaliações
  - [ ] Cada card com: estrelas, data, comentário, tags
  - [ ] Scroll infinito carrega mais avaliações
  - [ ] Mensagem "Nenhuma avaliação" se vazio
- [ ] Transição entre abas suave

### Controlador - RatingController
- [ ] `setRating()` atualiza rating selecionado
- [ ] `setComment()` atualiza comentário
- [ ] `toggleTag()` adiciona/remove tags
- [ ] `validateForm()` retorna true para válidos
- [ ] `validateForm()` retorna false para inválidos
- [ ] `submitRating()` faz POST correto
- [ ] `fetchUserRatingStats()` carrega stats
- [ ] `fetchUserRatings()` carrega lista com paginação
- [ ] `canRateUser()` previne avaliações duplicadas
- [ ] Cores calculadas corretamente
- [ ] Labels calculados corretamente
- [ ] Estados Rx atualizam observáveis

### Repositório - RatingRepository
- [ ] `submitRating()` salva localmente após envio
- [ ] `getUserRatings()` retorna lista
- [ ] `getUserRatingStats()` tenta cache local primeiro
- [ ] `hasRatedUser()` retorna boolean correto
- [ ] Errors são relançados corretamente

### API Client - RatingApiClient
- [ ] `submitRating()` constrói request correto
- [ ] `getUserRatings()` com paginação funciona
- [ ] `getUserRatingStats()` retorna stats
- [ ] `hasRatedUser()` retorna boolean

### Local DataSource - RatingLocalDataSource
- [ ] `saveRating()` salva em local storage
- [ ] `getRating()` recupera do cache
- [ ] `saveRatingStats()` salva stats
- [ ] `getRatingStats()` recupera stats
- [ ] `clearRatingCache()` limpa tudo

---

## 2️⃣ Testes do Módulo de Histórico de Corridas

### UI - Ride History Page
- [ ] Página abre com 2 abas: "Corridas" e "Estatísticas"
- [ ] **Aba Corridas**:
  - [ ] Barra de filtros aparece no topo
  - [ ] Chips de filtro: Status, Tipo, Data
  - [ ] Botão "Limpar" aparece quando há filtros ativos
  - [ ] Lista de corridas aparece
  - [ ] Cada card mostra:
    - [ ] Tipo de corrida com ícone
    - [ ] Data da corrida
    - [ ] Badge de status (cor diferente)
    - [ ] Localização (pickup → dropoff)
    - [ ] Distância, tempo, valor
  - [ ] Card é clicável (abre detalhes)
  - [ ] Scroll infinito carrega mais
  - [ ] Loading indicator ao carregar próxima página
  - [ ] Mensagem "Nenhuma corrida" se vazio
  
- [ ] **Aba Estatísticas**:
  - [ ] 4 cards com KPIs:
    - [ ] Total de Corridas
    - [ ] Ganhos Totais (R$ formatado)
    - [ ] Distância Total (km formatado)
    - [ ] Taxa de Conclusão (% formatado)
  - [ ] Cada card tem ícone
  - [ ] Valores formatados corretamente

### Filtros
- [ ] Filtro Status:
  - [ ] "Todas" mostra todas
  - [ ] "Concluídas" mostra apenas completed
  - [ ] "Canceladas" mostra apenas cancelled
  - [ ] Seleção atualiza lista
  - [ ] Página reseta para 1
  
- [ ] Filtro Tipo:
  - [ ] "Todos" mostra todos os tipos
  - [ ] "UberX" mostra apenas UberX
  - [ ] "Premier" mostra apenas Premier
  - [ ] "Moto" mostra apenas Moto
  - [ ] "Eats" mostra apenas Eats
  
- [ ] Filtro Data:
  - [ ] Abre date range picker
  - [ ] Seleciona data inicial
  - [ ] Seleciona data final
  - [ ] Filtra entre datas
  
- [ ] Botão Limpar:
  - [ ] Aparece quando há filtros
  - [ ] Remove todos os filtros
  - [ ] Recarrega dados

### Cores e Ícones
- [ ] Status "completed" → Verde ✓
- [ ] Status "cancelled" → Vermelho ✕
- [ ] Status "ongoing" → Azul →
- [ ] UberX → Ícone carro preto
- [ ] Premier → Ícone táxi azul
- [ ] Moto → Ícone motocicleta
- [ ] Eats → Ícone restaurante

### Controlador - RideController
- [ ] `loadRideHistory()` carrega corridas
- [ ] `loadNextPage()` carrega próxima página
- [ ] `loadRideDetails()` carrega detalhes
- [ ] `loadStatistics()` carrega KPIs
- [ ] `setStatusFilter()` atualiza filtro
- [ ] `setRideTypeFilter()` atualiza filtro
- [ ] `setDateRange()` atualiza intervalo
- [ ] `clearFilters()` reseta todos
- [ ] `getStatusColor()` retorna cor correta
- [ ] `getRideTypeColor()` retorna cor correta
- [ ] `getRideTypeIcon()` retorna ícone correto
- [ ] `getStatisticValue()` formata corretamente

### API Client - RideApiClient
- [ ] `getRideHistory()` retorna lista
- [ ] `getRideHistory()` com status filtra
- [ ] `getRideHistory()` com data filtra
- [ ] `getRideDetails()` retorna ride
- [ ] `getRideStatistics()` retorna stats
- [ ] `getMonthlyStats()` retorna monthly

---

## 3️⃣ Testes de Integração

### Navegação
- [ ] `/rating-submission` abre com arguments
- [ ] `/user-profile-ratings` abre com arguments
- [ ] `/ride-history` abre com arguments
- [ ] Back button volta corretamente
- [ ] Deep linking funciona

### GetX Dependency Injection
- [ ] `RatingController` está registrado
- [ ] `RideController` está registrado
- [ ] Controllers podem ser acessados via `Get.find()`
- [ ] Dependencies inicializam corretamente
- [ ] Não há erros de tipo

### Data Flow
- [ ] Enviar avaliação → Salva local → Pode ser recuperada
- [ ] Carregar histórico → Mostra dados → Pode filtrar
- [ ] Estadosreagem a mudanças de filtro
- [ ] Loading states funcionam
- [ ] Error messages aparecem

### Performance
- [ ] Scroll é smooth (60 fps)
- [ ] Imagens carregam sem crash
- [ ] Memoria não cresce indefinidamente
- [ ] Múltiplos loads não causam duplicação

---

## 4️⃣ Testes de Edge Cases

### RatingSubmissionPage
- [ ] Enviar com nome vazio (não deve permitir)
- [ ] Enviar com comentário muito longo (trunca)
- [ ] Enviar 50+ tags (app não trava)
- [ ] Sem imagem do usuário (mostra ícone)
- [ ] Fechar durante envio (loading cancela)

### RideHistoryPage
- [ ] Filtros com nenhuma correspondência
- [ ] Scroll no final lista (sem duplicação)
- [ ] Múltiplos filtros simultâneos
- [ ] Dates com format diferente
- [ ] Valores muito grandes (10K km, R$ 50K)

### Geral
- [ ] Sem internet (error message)
- [ ] Timeout na request (retry)
- [ ] Dados corrompidos no cache (fallback)
- [ ] Múltiplas abas abertas (sem conflito)

---

## 5️⃣ Testes de Acessibilidade

- [ ] Cores com contraste suficiente
- [ ] Texto legível (mínimo 14sp)
- [ ] Botões acessíveis (mínimo 48dp)
- [ ] Descrições de imagem (semantics)
- [ ] Navegação por teclado funciona

---

## 6️⃣ Testes Manuais Completos

### Cenário 1: Avaliar Motorista
```
1. Login como passageiro
2. Ir para Histórico de Corridas
3. Selecionar uma corrida concluída
4. Clicar em "Avaliar"
5. Selecionar 5 estrelas
6. Adicionar comentário
7. Selecionar tags
8. Clicar Enviar
9. Verificar sucesso
10. Ver perfil do motorista com nova avaliação
```

### Cenário 2: Filtrar Corridas
```
1. Login como passageiro
2. Ir para Histórico
3. Filtrar por "Concluídas"
4. Adicionar filtro de data
5. Adicionar filtro de tipo "Premier"
6. Scroll para carregar mais
7. Clicar em Limpar
8. Verificar todos os filtros removidos
```

### Cenário 3: Ver Estatísticas
```
1. Login como motorista
2. Ir para Histórico
3. Clicar em Aba "Estatísticas"
4. Verificar 4 cards
5. Verificar formatação de valores
6. Voltar para aba "Corridas"
```

---

## ✅ Checklist Final

- [ ] Todos os testes unitários passam
- [ ] Todos os testes de integração passam
- [ ] Sem warnings no console
- [ ] Sem crashes
- [ ] Performance aceitável
- [ ] UX intuitiva
- [ ] Validações funcionam
- [ ] Dados persistem corretamente
- [ ] Erros são tratados
- [ ] Documentação está atualizada

---

## 📝 Reportar Bugs

Ao encontrar um bug, documumente:
1. **Passo para reproduzir**
2. **Resultado esperado**
3. **Resultado atual**
4. **Device/SO**
5. **Logs de erro**
6. **Screenshot/Video**

