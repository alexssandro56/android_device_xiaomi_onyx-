# OuroborOS

> **Linhagem infinita.** A serpente que morde a própria cauda: o símbolo do ∞.

**OuroborOS** é uma ROM feita do zero em cima do **LineageOS 24 puro** (Android 17).
Nada de forks de outras ROMs no manifest: tudo o que é OuroborOS é código próprio.
ZeroOne OS, Infinity X e Pentas são **inspiração**, não código copiado.

| Origem | Símbolo no nome |
|---|---|
| **Lineage**OS (única base) | a linhagem: o ciclo que se renova |
| **Infinity** X | o Ouroboros é o símbolo antigo do infinito |
| **ZeroOne** OS | o ciclo 0 → 1 → 0, sem fim |
| **Pentas** | "palco" em indonésio: o lugar onde o jogo acontece |

- Nome: **OuroborOS** · versão **1.0 "Genesis"**
- Produto: `ouroboros_<device>` (ex.: `ouroboros_onyx`)
- Propriedades: `ro.ouro.*`
- Branch dos repositórios próprios: `ouro-17`

---

## Arquitetura

```
AOSP 17
 └─ LineageOS 24 (lineage-24.0, sem modificações)
     └─ OuroborOS (ouro-17), só repositórios próprios:
         ├─ vendor/ouroboros          marca, versão, overlays, lista de apps
         ├─ packages/apps/OuroCenter  app da ROM: Sobre + Modo Jogo
         └─ device/xiaomi/onyx        este repositório, produto ouroboros_onyx
```

## Conteúdo de `rom/`

Cada pasta vira um repositório próprio no GitHub:

| Pasta | Repositório | O que tem |
|---|---|---|
| `vendor_ouroboros/` | `android_vendor_ouroboros` | `config/common.mk`, `config/version.mk`, overlay do framework |
| `packages_apps_OuroCenter/` | `android_packages_apps_OuroCenter` | o app Ouro Center (Java, sem bibliotecas externas) |
| `manifest/snippets/ouroboros.xml` | local manifest (ou fork do `LineageOS/android`) | adiciona só os 3 repositórios acima |

## Ouro Center (v1)

O primeiro app próprio da ROM, privilegiado e assinado com a chave da plataforma:

- **Sobre:** versão da OuroborOS, tipo de build, mantenedor, aparelho, Android e patch.
- **Modo Jogo:** bloco nas Configurações rápidas e botão no app. Ao ativar, ele:
  - liga o Não perturbe (só prioridade);
  - esconde as notificações flutuantes;
  - desliga o brilho adaptável;
  - mantém a tela ligada por 30 minutos.

  Cada item pode ser desligado. Ao desativar, tudo volta ao valor anterior. Se o
  aparelho reiniciar com o modo ligado, os valores também são restaurados.

O código compila contra o framework do Android 17. Ainda não foi testado num aparelho.

## Roteiro: recursos próprios

Ideias inspiradas nas outras ROMs, escritas do zero, uma de cada vez:

1. **Modo Jogo 2:** ativar sozinho ao abrir um app marcado como jogo, com overlay de FPS
   e temperatura (a ideia do Pentas).
2. **Personalização da barra de status:** posição do relógio, estilo da bateria, indicador
   de velocidade da rede (precisa de um fork próprio de `frameworks/base`, com só esses commits).
3. **Temas:** cores de destaque e formas de ícone como overlays em `vendor/ouroboros`.
4. **Atualizador OTA:** Updater da Lineage apontando para um servidor próprio.
5. **Animação de boot** com o símbolo da OuroborOS.

## Passo a passo

### 1. Criar os repositórios (branch `ouro-17`)

- `android_vendor_ouroboros`: conteúdo de `rom/vendor_ouroboros/`
- `android_packages_apps_OuroCenter`: conteúdo de `rom/packages_apps_OuroCenter/`

### 2. Sincronizar

```bash
mkdir ouroboros && cd ouroboros
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
cp <este repo>/rom/manifest/snippets/ouroboros.xml .repo/local_manifests/
# + o local manifest que você já usa para o onyx (kernel, blobs, hardware/xiaomi)
repo sync -c -j$(nproc --all) --force-sync --no-tags
```

### 3. Compilar

```bash
source build/envsetup.sh
lunch ouroboros_onyx-bp4a-userdebug   # confira o nome do release rodando "lunch" sem argumentos
m bacon -j$(nproc --all)
```

Precisa de Linux com ~400 GB livres e 32 GB+ de RAM (64 GB recomendado).

## Pentas (opcional)

O Pentas depende de mudanças da Yasvara no `frameworks/base` (o serviço "Nada"), por isso
fica desligado. Para incluir: traga esses commits para um fork próprio do `frameworks/base`,
adicione `packages/apps/Pentas` ao manifest e defina `TARGET_INCLUDE_PENTAS := true` no
`ouroboros_onyx.mk`. A sepolicy dele entra sozinha pelo `BoardConfig.mk` quando o app está
na árvore.

## Licença

Apache-2.0, como o LineageOS. Base: [LineageOS](https://github.com/LineageOS).
