# Farm Optimizer V2.2

Farm Optimizer compartilhável para o clã, com login simples, planejamento diário, Booster Cards e área administrativa.

## Usuários

Players autorizados:

- `Mouse_Dirty`
- `Gokachu`
- `xcviniee`
- `kauamatheussc`

Defina uma senha individual para cada conta antes de usar o sistema.

### Administrador

- Nick: `admin`
- Senha: configure uma senha própria para a conta de administrador.

O administrador é responsável pelo cadastro e manutenção das sagas e NPCs.

## Funcionalidades conferidas

- Rank, VIP e Clã são somados ao drop base de 100%.
- Prestígio 0 = x1, Prestígio 1 = x2, Prestígio 2 = x3 e assim por diante.
- Boosters 200%, 300% e 400% são multiplicadores finais e NÃO acumulam entre si no mesmo recurso.
- Existem 3 Booster Cards: TP, Money e XP.
- Cada card permite escolher somente um entre 200%, 300% e 400%.
- TP, Money e XP podem ter boosters diferentes ao mesmo tempo.
- Horas de farm por dia controlam quantas execuções de sagas normais cabem no dia.
- Sagas normais usam o cooldown cadastrado.
- Desafios de 24h contam no máximo 1x por dia.
- Bardock usa cooldown de 8h e possui configuração de até 3 execuções por dia.
- Cada jogador possui configuração e seleção de sagas próprias.
- Botões para selecionar todas as sagas e desmarcar todas as sagas.
- Totais diários de TP, Money e XP.
- Admin possui CRUD completo de sagas e NPCs.
- Rotas de escrita administrativas são protegidas no backend, não apenas escondidas no frontend.
- Backend possui healthcheck para evitar o frontend iniciar antes do Express estar disponível.

## Dados importados

As duas planilhas foram conferidas contra o `db/init.sql`.

Sagas normais:

- Saga Grande Torneio — 48 NPCs
- Saga Boo — 53 NPCs
- Saga Batalha dos Deuses — 50 NPCs
- Saga Torneio Uni.6 — 30 NPCs
- Saga Black — 33 NPCs
- Saga Torneio do Poder — 65 NPCs
- Saga Granolah — 32 NPCs

Desafios 24h:

- Desafio Broly
- Desafio Jiren
- Desafio Moro
- Desafio Zeno

Bardock:

- DLC Bardock — 25 NPCs

Os valores de TP, Money e XP das duas planilhas conferem com os registros do banco.

## Docker

```bash
docker compose up -d --build
```

Farm Optimizer: `http://localhost:8080`

Adminer: `http://localhost:8081`

MySQL:

- servidor: `db`
- usuário: `root`
- senha: use a senha configurada para o banco no ambiente local.
- banco: `farm_optimizer`

## Importante ao atualizar uma instalação existente

O banco usa volume persistente. Se você estiver atualizando uma instalação antiga e quiser recriar os dados iniciais do `init.sql`, execute:

```bash
docker compose down -v
docker compose up -d --build
```

Isso apaga o volume do MySQL e recria o banco inicial.

## GitHub / .env

Para um repositório público, prefira manter as credenciais no `.env` local e publicar somente um `.env.example`. O projeto continua usando `.env` normalmente no Docker Compose.
