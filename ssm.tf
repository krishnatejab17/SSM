data "aws_ssm_parameter" "db_password" {
  name = "/prod/app/db_password"
}
