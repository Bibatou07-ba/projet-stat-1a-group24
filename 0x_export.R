# Export df communes
aws.s3::s3write_using(
  communes,
  FUN = readr::write_csv,
  object = "my_folder/BPE_ENS.csv",
  bucket = bucket,
  opts = list("region" = "")
)