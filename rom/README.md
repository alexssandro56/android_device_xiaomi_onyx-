# OuroborOS

> **Linhagem infinita.** A serpente que morde a própria cauda: o símbolo do ∞.

**OuroborOS** junta as três origens da ROM em um nome só:

| Origem | Símbolo no nome |
|---|---|
| **Lineage**OS (base) | a linhagem: o ciclo que se renova |
| **Infinity** X | o Ouroboros é o símbolo antigo do infinito |
| **ZeroOne** OS | o ciclo 0 → 1 → 0, sem fim |
| **Pentas** (Yasvara) | "pentas" é "palco" em indonésio: o lugar onde o jogo acontece |

E termina em **OS**: Ouroboros → Ourobor**OS**.

- Nome: **OuroborOS**
- Prefixo dos produtos: `ouroboros_<device>` (ex.: `ouroboros_onyx`)
- Propriedades: `ro.ouro.*`
- Branch: `ouro-17` (Android 17 / LineageOS 24)
- Primeira versão: **1.0 "Genesis"**

Outras opções de nome, se preferir: **Aeterna OS**, **Lumen01**, **Onyxia**, **Infinea**.

---

## Arquitetura

```
AOSP 17
 └─ LineageOS 24 (lineage-24.0)
     └─ ZeroOne OS (zero-17)            ← base do manifest e do vendor/lineage
         └─ OuroborOS (ouro-17)
             ├─ frameworks/base      = ZeroOne + Nada/Pentas (Yasvara) + recursos do Infinity X
             ├─ packages/apps/Settings = ZeroOne + telas do Infinity X
             ├─ packages/apps/Pentas   (Yasvara, sem mudanças)
             ├─ vendor/ouroboros      (marca, versão, pacotes)
             └─ device/xiaomi/onyx    (este repositório, produto ouroboros_onyx)
```

Por que a ZeroOne como base: ela já é LineageOS 24 + mudanças próprias, o mesmo
`lineage-24.0` que este device tree usa. O Infinity X e a Yasvara mexem nos mesmos
repositórios (`frameworks/base`, `Settings`, `SystemUI`), e dois forks do mesmo
repositório não podem entrar juntos no manifest: o jeito é **um fork nosso** com as
mudanças das duas trazidas por cherry-pick.

## O que já está neste repositório

| Arquivo | Para quê |
|---|---|
| `ouroboros_onyx.mk` | produto OuroborOS para o onyx (herda o `lineage_onyx.mk` e adiciona o `vendor/ouroboros`) |
| `AndroidProducts.mk` | registra `ouroboros_onyx` (o `lineage_onyx` continua funcionando) |
| `BoardConfig.mk` | inclui a sepolicy do Pentas quando `packages/apps/Pentas` existe |
| `rom/manifest/snippets/ouroboros.xml` | local manifest: Pentas e dependências, forks `ouro-17`, apps do Infinity X (fase 2) |
| `rom/vendor_ouroboros/` | esqueleto do futuro repositório `android_vendor_ouroboros` |
| `rom/scripts/ouro-port.sh` | prepara o branch `ouro-17` num repositório e lista os commits a portar |

## Passo a passo

### 1. Criar os repositórios no GitHub

- `android_vendor_ouroboros` (branch `ouro-17`): conteúdo de `rom/vendor_ouroboros/`
- `android_frameworks_base` (branch `ouro-17`): fork de `ZeroOne-OS/android_frameworks_base`
- `android_packages_apps_Settings` (branch `ouro-17`): fork de `ZeroOne-OS/android_packages_apps_Settings`
- (opcional) `android` (manifest): fork de `ZeroOne-OS/android`, com `snippets/ouroboros.xml`

### 2. Sincronizar

```bash
mkdir ouroboros && cd ouroboros
repo init -u https://github.com/ZeroOne-OS/android -b zero-17 --git-lfs
mkdir -p .repo/local_manifests
cp <este repo>/rom/manifest/snippets/ouroboros.xml .repo/local_manifests/
# + o local manifest que você já usa para o onyx (kernel, vendor blobs, hardware/xiaomi)
repo sync -c -j$(nproc --all) --force-sync --no-tags
```

### 3. Juntar as mudanças (a parte de verdade)

```bash
device/xiaomi/onyx/rom/scripts/ouro-port.sh frameworks/base
device/xiaomi/onyx/rom/scripts/ouro-port.sh packages/apps/Settings
```

O script cria `ouro-17` a partir do `zero-17`, busca Yasvara e Infinity X e lista os
commits. Ordem sugerida:

1. **Pentas (obrigatório para compilar):** o `Pentas/Android.bp` usa `:yasvara-nada-aidl`
   e `:yasvara-nada-client`, que vêm do `frameworks/base` da Yasvara, junto com o
   `PentasService` no system_server. Traga esses commits primeiro.
2. **Pantau:** o Pentas usa `yasvara.pantau-java` e o daemon `pantaud`, que estão em
   `Yasvara/android_vendor_yasvara/pantau`. Copie essa pasta para
   `vendor/ouroboros/pantau` (Apache-2.0, mantenha os créditos). Não sincronize o
   `vendor/yasvara` inteiro: ele conflita com o `vendor/lineage`.
3. **Infinity X:** escolha os recursos (personalizações de status bar, QS, lockscreen, etc.)
   e traga um por vez, compilando entre eles.

Depois: `git push <seu fork> ouro-17` em cada repositório.

### 4. Compilar

```bash
source build/envsetup.sh
lunch ouroboros_onyx-bp4a-userdebug   # confira o release com: lunch (sem argumentos)
m bacon -j$(nproc --all)
```

Precisa de uma máquina Linux com ~400 GB livres e 32 GB+ de RAM (64 GB recomendado).

## Créditos e licenças

- [LineageOS](https://github.com/LineageOS): Apache-2.0
- [ZeroOne OS](https://github.com/ZeroOne-OS)
- [Project Infinity X](https://github.com/ProjectInfinity-X)
- [Yasvara / Pentas](https://github.com/Yasvara/android_packages_apps_Pentas): Apache-2.0, fork do GameSpace de chaldeaprjkt

Mantenha os cabeçalhos de copyright e o autor original nos commits portados
(`git cherry-pick` já preserva o autor), e cite os projetos na página da ROM.
