# AGENTS.md

Hijo `-arch` de [pj-template-arch](https://github.com/robert-flo/pj-template-arch) en modo
dependencia: la plantilla genera el Makefile, `pa`, `.gitignore`, los scripts
(check_upstream, publicar, update-local, update_package) y los workflows (cron de update
`25 6 * * *`, ci, caller de sync); `./pa` regenera y valida. Lo versionado propio del hijo:
`paquete.yml` (pkgname, fuente, canal, template_ref), `PKGBUILD`, `.SRCINFO`, `tests/`,
`README.md` y `AGENTS.md`.

Fuente del paquete: robert-flo/ravn-home-niri, anclada a su último tag estable vN.N
(hoy v0.1.0). El contenido previo a la estandarización vive en la rama `legacy`
(solo lectura).

Comandos del hijo:
- `./pa check` con PJ_TEMPLATE_DIR apuntando a un checkout de la plantilla: gates completos.
- `bash tests/test-contrato-empaquetado.sh`: contrato offline de la fuente (tag archive)
  y del sha fijado en PKGBUILD/.SRCINFO.
