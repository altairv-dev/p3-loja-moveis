# Loja de Móveis

App Flutter para gerenciar registros **localmente** (lista em memória, sem API,
banco ou persistência). Cada registro tem três campos de texto obrigatórios:
**Móvel**, **Material** e **Ambiente**.

## Funcionalidades
- **Listagem:** Móvel como título; Material e Ambiente como informações complementares.
- **Cadastro:** botão "Novo" abre o formulário com os três campos.
- **Edição:** tocar em um registro abre o formulário preenchido; salvar substitui o item (sem duplicar).
- **Exclusão:** ícone de lixeira remove o registro.
- **Validação:** campos vazios ou só com espaços não são salvos.
- A lista é atualizada imediatamente via `setState`.
- Registro de exemplo já presente: Móvel: Mesa; Material: Madeira; Ambiente: Sala.

## Como executar
1. Instale o [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Na pasta do projeto, gere as pastas de plataforma (só na primeira vez) e rode:
   ```bash
   flutter create . --project-name loja_moveis
   flutter pub get
   flutter run
   ```

## Estrutura
- `lib/main.dart` — ponto de entrada
- `lib/registro.dart` — modelo
- `lib/lista_page.dart` — listagem, exclusão e navegação (StatefulWidget)
- `lib/form_page.dart` — formulário de cadastro/edição com validação
