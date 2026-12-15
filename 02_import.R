library(aws.s3)

bucket_name <- "hcoulibaly"
file_path <- "diffusion/projet/loto_201911[1].csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)
