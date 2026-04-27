# Configuración de Alacritty

Esta carpeta contiene tu configuración personal de Alacritty.

## Estructura de archivos

```text
/home/fulanito/dotfiles/alacritty/config
├── alacritty.toml
├── alacritty.toml.3643bc36.bak
├── alacritty.yml
└── themes
    ├── images
    │   ├── acme.png
    │   ├── afterglow.png
    │   ├── alabaster_dark.png
    │   ├── alabaster.png
    │   ├── alacritty_0_12.png
    │   ├── argonaut.png
    │   ├── ashes_dark.png
    │   ├── ashes_light.png
    │   ├── aura.png
    │   ├── autumn.png
    │   ├── ayu_dark.png
    │   ├── ayu_light.png
    │   ├── ayu_mirage.png
    │   ├── baitong.png
    │   ├── base16_default_dark.png
    │   ├── blood_moon.png
    │   ├── bluish.png
    │   ├── breeze.png
    │   ├── campbell.png
    │   ├── carbonfox.png
    │   ├── catppuccin_frappe.png
    │   ├── catppuccin_latte.png
    │   ├── catppuccin_macchiato.png
    │   ├── catppuccin_mocha.png
    │   ├── challenger_deep.png
    │   ├── chicago95.png
    │   ├── citylights.png
    │   ├── Cobalt2.png
    │   ├── cyber_punk_neon.png
    │   ├── dark_pastels.png
    │   ├── dark_plus.png
    │   ├── dark_pride.png
    │   ├── dawnfox.png
    │   ├── dayfox.png
    │   ├── deep_space.png
    │   ├── doom_one.png
    │   ├── dracula_plus.png
    │   ├── dracula.png
    │   ├── duskfox.png
    │   ├── enfocado_dark.png
    │   ├── enfocado_light.png
    │   ├── everforest_dark.png
    │   ├── everforest_light.png
    │   ├── falcon.png
    │   ├── flat_remix.png
    │   ├── flexoki.png
    │   ├── github_dark_colorblind.png
    │   ├── github_dark_default.png
    │   ├── github_dark_dimmed.png
    │   ├── github_dark_high_contrast.png
    │   ├── github_dark.png
    │   ├── github_dark_tritanopia.png
    │   ├── github_light_colorblind.png
    │   ├── github_light_default.png
    │   ├── github_light_high_contrast.png
    │   ├── github_light.png
    │   ├── github_light_tritanopia.png
    │   ├── gnome_terminal.png
    │   ├── google.png
    │   ├── gotham.png
    │   ├── gruber_darker.png
    │   ├── gruvbox_dark.png
    │   ├── gruvbox_light.png
    │   ├── gruvbox_material_hard_dark.png
    │   ├── gruvbox_material_hard_light.png
    │   ├── gruvbox_material_medium_dark.png
    │   ├── gruvbox_material_medium_light.png
    │   ├── hardhacker.png
    │   ├── hatsunemiku.png
    │   ├── high_contrast.png
    │   ├── horizon_dark.png
    │   ├── hyper.png
    │   ├── iceberg.png
    │   ├── inferno.png
    │   ├── iris.png
    │   ├── iterm.png
    │   ├── kanagawa_dragon.png
    │   ├── kanagawa_wave.png
    │   ├── kimbie_dark.png
    │   ├── kimbie_light.png
    │   ├── kitty.png
    │   ├── konsole_linux.png
    │   ├── linux.png
    │   ├── low_contrast.png
    │   ├── mariana.png
    │   ├── marine_dark.png
    │   ├── material_theme_mod.png
    │   ├── material_theme.png
    │   ├── meliora.png
    │   ├── miasma.png
    │   ├── midnight_haze.png
    │   ├── monokai_charcoal.png
    │   ├── monokai.png
    │   ├── monokai_pro.png
    │   ├── moonfly.png
    │   ├── moonlight_ii_vscode.png
    │   ├── msx.png
    │   ├── nightfly.png
    │   ├── nightfox.png
    │   ├── night_owlish_light.png
    │   ├── night_owl.png
    │   ├── noctis_lux.png
    │   ├── nordfox.png
    │   ├── nordic.png
    │   ├── nord_light.png
    │   ├── nord.png
    │   ├── nvim_dark.png
    │   ├── oceanic_next.png
    │   ├── omni.png
    │   ├── one_dark.png
    │   ├── one_light.png
    │   ├── oxocarbon.png
    │   ├── palenight.png
    │   ├── panda.png
    │   ├── papercolor_dark.png
    │   ├── papercolor_light.png
    │   ├── papertheme.png
    │   ├── pastel_dark.png
    │   ├── pencil_dark.png
    │   ├── pencil_light.png
    │   ├── rainbow.png
    │   ├── remedy_dark.png
    │   ├── rigel.png
    │   ├── rose_pine_dawn.png
    │   ├── rose_pine_moon.png
    │   ├── rose_pine.png
    │   ├── seashells.png
    │   ├── selenized_dark.png
    │   ├── selenized_light.png
    │   ├── seoul256-light.png
    │   ├── smoooooth.png
    │   ├── snazzy.png
    │   ├── solarized_dark.png
    │   ├── solarized_light.png
    │   ├── solarized_osaka.png
    │   ├── sonokai.png
    │   ├── spacegray.png
    │   ├── synthwave_84.png
    │   ├── taerminal.png
    │   ├── tango_dark.png
    │   ├── tender.png
    │   ├── terafox.png
    │   ├── terminal_app.png
    │   ├── thelovelace.png
    │   ├── tokyo_night_enhanced.png
    │   ├── tokyo_night.png
    │   ├── tokyo_night_storm.png
    │   ├── tomorrow_night_bright.png
    │   ├── tomorrow_night.png
    │   ├── ubuntu.png
    │   ├── vesper.png
    │   ├── vscode.png
    │   ├── wombat.png
    │   ├── xterm.png
    │   └── zenburn.png
    ├── LICENSE
    ├── print_colors.sh
    ├── README.md
    └── themes
        ├── acme.toml
        ├── afterglow.toml
        ├── alabaster_dark.toml
        ├── alabaster.toml
        ├── alacritty_0_12.toml
        ├── argonaut.toml
        ├── ashes_dark.toml
        ├── ashes_light.toml
        ├── aura.toml
        ├── autumn.toml
        ├── ayu_dark.toml
        ├── ayu_light.toml
        ├── ayu_mirage.toml
        ├── baitong.toml
        ├── base16_default_dark.toml
        ├── blood_moon.toml
        ├── bluish.toml
        ├── breeze.toml
        ├── campbell.toml
        ├── carbonfox.toml
        ├── catppuccin_frappe.toml
        ├── catppuccin_latte.toml
        ├── catppuccin_macchiato.toml
        ├── catppuccin_mocha.toml
        ├── catppuccin.toml
        ├── challenger_deep.toml
        ├── chicago95.toml
        ├── citylights.toml
        ├── Cobalt2.toml
        ├── cyber_punk_neon.toml
        ├── dark_pastels.toml
        ├── dark_plus.toml
        ├── dark_pride.toml
        ├── dawnfox.toml
        ├── dayfox.toml
        ├── deep_space.toml
        ├── doom_one.toml
        ├── dracula_plus.toml
        ├── dracula.toml
        ├── duskfox.toml
        ├── enfocado_dark.toml
        ├── enfocado_light.toml
        ├── everforest_dark.toml
        ├── everforest_light.toml
        ├── falcon.toml
        ├── flat_remix.toml
        ├── flexoki.toml
        ├── github_dark_colorblind.toml
        ├── github_dark_default.toml
        ├── github_dark_dimmed.toml
        ├── github_dark_high_contrast.toml
        ├── github_dark.toml
        ├── github_dark_tritanopia.toml
        ├── github_light_colorblind.toml
        ├── github_light_default.toml
        ├── github_light_high_contrast.toml
        ├── github_light.toml
        ├── github_light_tritanopia.toml
        ├── gnome_terminal.toml
        ├── google.toml
        ├── gotham.toml
        ├── gruber_darker.toml
        ├── gruvbox_dark.toml
        ├── gruvbox_light.toml
        ├── gruvbox_material_hard_dark.toml
        ├── gruvbox_material_hard_light.toml
        ├── gruvbox_material_medium_dark.toml
        ├── gruvbox_material_medium_light.toml
        ├── gruvbox_material.toml
        ├── hardhacker.toml
        ├── hatsunemiku.toml
        ├── high_contrast.toml
        ├── horizon_dark.toml
        ├── hyper.toml
        ├── iceberg.toml
        ├── inferno.toml
        ├── iris.toml
        ├── iterm.toml
        ├── kanagawa_dragon.toml
        ├── kanagawa_wave.toml
        ├── kimbie_dark.toml
        ├── kimbie_light.toml
        ├── kitty.toml
        ├── konsole_linux.toml
        ├── linux.toml
        ├── low_contrast.toml
        ├── Mariana.toml
        ├── marine_dark.toml
        ├── material_theme_mod.toml
        ├── material_theme.toml
        ├── meliora.toml
        ├── miasma.toml
        ├── midnight_haze.toml
        ├── monokai_charcoal.toml
        ├── monokai_pro.toml
        ├── monokai.toml
        ├── moonfly.toml
        ├── moonlight_ii_vscode.toml
        ├── msx.toml
        ├── nightfly.toml
        ├── nightfox.toml
        ├── night_owlish_light.toml
        ├── night_owl.toml
        ├── noctis_lux.toml
        ├── nordfox.toml
        ├── nordic.toml
        ├── nord_light.toml
        ├── nord.toml
        ├── nvim_dark.toml
        ├── oceanic_next.toml
        ├── omni.toml
        ├── one_dark.toml
        ├── one_light.toml
        ├── oxocarbon.toml
        ├── palenight.toml
        ├── panda.toml
        ├── papercolor_dark.toml
        ├── papercolor_light.toml
        ├── papertheme.toml
        ├── pastel_dark.toml
        ├── pencil_dark.toml
        ├── pencil_light.toml
        ├── rainbow.toml
        ├── remedy_dark.toml
        ├── rigel.toml
        ├── rose_pine_dawn.toml
        ├── rose_pine_moon.toml
        ├── rose_pine.toml
        ├── seashells.toml
        ├── selenized_dark.toml
        ├── selenized_light.toml
        ├── seoul256-light.toml
        ├── smoooooth.toml
        ├── snazzy.toml
        ├── solarized_dark.toml
        ├── solarized_light.toml
        ├── solarized_osaka.toml
        ├── sonokai.toml
        ├── spacegray.toml
        ├── synthwave_84.toml
        ├── taerminal.toml
        ├── tango_dark.toml
        ├── tender.toml
        ├── terafox.toml
        ├── terminal_app.toml
        ├── thelovelace.toml
        ├── tokyo_night_enhanced.toml
        ├── tokyo_night_storm.toml
        ├── tokyo_night.toml
        ├── tomorrow_night_bright.toml
        ├── tomorrow_night.toml
        ├── ubuntu.toml
        ├── vesper.toml
        ├── vscode.toml
        ├── wombat.toml
        ├── xterm.toml
        └── zenburn.toml

4 directories, 318 files
```
