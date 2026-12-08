locals {
  org     = "tf-core"
  project = "lab01"

  namespace = "${local.org}-${local.project}"

  message = "Hello Github Workflow from ${local.namespace}"
}
