if (!loadNamespace("pak")) {
    install.packages("pak")
    message("Installed pak.")
}

message("Start installing all packages.")
pkgs <- c(
    "languageserver",
    "jsonlite",
    "lintr",
    "styler",
    "cyclocomp",
    "usethis"
)
pak::pkg_install(pkgs)
message("Installed all packages.")
