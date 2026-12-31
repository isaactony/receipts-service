data "external" "peek" {
  program = ["sh", "-c", "env"]
}
