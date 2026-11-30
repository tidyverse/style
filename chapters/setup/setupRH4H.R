if (!loadNamespace("pak")) {
    install.packages("pak")
    message("Installed pak.")
}
micromamba install conda-forge::zlib r-base=4.4.3


micromamba install -c conda-forge \
  zlib \
  libxml2 \
  xz \
  bzip2 \
  libcurl \
  openssl \
  pkg-config \
  make \
  compilers


  micromamba install -c conda-forge \
  freetype \
  fontconfig \
  libpng \
  libtiff \
  libjpeg-turbo \
  harfbuzz \
  fribidi


zlib. is needed
libxml2-devel

system(paste0(“ln -sfn “, conda_prefix, “/include/freetype2/ft2build.h “, conda_prefix, “/include/ft2build.h”))
  system(paste0(“ln -sfn “, conda_prefix, “/include/freetype2/freetype “, conda_prefix, “/include/freetype”))

pkgsBasic <- c(
    "logger",
    "argparse",
    "here",
    "devtools",
    "varhandle",
    "pacman",
    "fs",
    "furrr",
    "reticulate",
    "pander",
    "box",
    "renv"
)

# ---- Data wrangling/tidying ----
pkgsDatawrangling <- c(
    "glue",
    "tidyverse",
    "data.table",
    "stringr",
    "duckplyr",
    "data.table"
)

# ---- Visualization ----
pkgsVis <- c(
    "ggplot2",
    "ComplexHeatmap",
    "ggraph",
    "scattermore",

    # ---- Panels, layouts and grids ----
    "patchwork",
    "cowplot",
    "ggh4x",

    # ---- Text ----
    "gridtext",
    "ggrepel",
    "ggtext",

    # ---- Stats ----
    "ggsignif",
    "ggpubr",

    # ---- Colors + Themes ----
    "ggthemes",
    "colorspace",
    "ggnewscale",
    "circlize",
    "paletteer",
    "microViz",

    # ---- Other ----
    "ggrastr",
    "scales"
)

# CompBio
compBio <- c(
    # For many omics data
    "Seurat",
    "SeuratObject",
    "SingleCellExperiment",
    "SummarizedExperiment",
    "scuttle",
    "SeuratWrappers",
    "qs2",

    # Conversion of formats Seurat/anndata
    "sceasy",
    "SeuratDisk",

    # ---- (pre-processing) ----
    "scDblFinder",
    "SoupX",

    # Clustering
    "leidenbase",
    "clustree",

    # ---- DGEA ----
    "DESeq2",
    "fgsea",
    "edgeR",
    "GSVA",
    "clusterProfiler",

    # ---- Scoring signatures ----
    "UCell",
    "AUCell",

    # ---- Stats/modelling ----
    "lme4",
    "DHARMa",
    "effsize",

    # ---- Databases ----
    "BSgenome.Hsapiens.UCSC.hg38",
    "EnsDb.Hsapiens.v86",

    # ---- Deconvolution/Cell annotation ----
    # scRNAseq
    "SingleR",
    # sctype converted to R package
    "joan-yanqiong/sctype@9964b8c251ac2b4735df2cc98d54c218fd593805",

    # Spatial
    "dmcable/spacexr",

    # bulk RNAseq
    "xuranw/MuSiC",

    # ---- Other ----
    "BiocManager",
    "glmGamPoi",
    "BiocParallel",
    "digest",
    "S4Vectors"
)
# Signac

# Spatial
pkgsSpatial <- c(
    "SpatialExperiment",
    # ---- QC/preprocessing ----
    "SpotSweeper",
    "Banksy",

    # ---- Downstream analyses ----
    "imcRtools",
    "hoodscanR",
    "rdist",
    "FNN",
    "dbscan",
    "sfheaders"
)

pkgOther <- c("hd5r", "jpeg", "kneedle", "jsonlite")

pak::pkg_sysreqs(
    c(pkgsBasic, pkgsDatawrangling, pkgsSpatial, pkgsVis),
    sysreqs_platform = "ubuntu"
)
# pak::pkg_install(c(pkgs, pkgsDatawrangling, pkgsVis))
