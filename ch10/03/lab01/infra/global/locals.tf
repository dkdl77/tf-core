locals {
  org       = "tf-core"
  project   = "oidc-github"
  namespace = "${local.org}-${local.project}"

  github = {
    owner    = "bespin-multi-cloud-6"
    owner_id = "266478071"
  }

  iamoidcp = {
    name            = "github-actions" #github-workflow를 action으로 변경 이유는? ㅁㄹ tf plan할 대 chnage가 없어야해서 바꾼듯..? 이유는 정확히 모름 

    url             = "https://token.actions.githubusercontent.com"
    client_id_list  = ["sts.amazonaws.com"]
    thumbprint_list = ["ffffffffffffffffffffffffffffffffffffffff"]
  }

  iamrole = {
    name = "github-actions"

    assume_role_policy = {
      Statement = {
        Condition = {
          aud = "sts.amazonaws.com"
          sub = [
            "repo:${local.github.owner}/*:*",                         # 이름 형식 (2026-07-15 이전 저장소)
            "repo:${local.github.owner}@${local.github.owner_id}/*:*" # 불변 형식 (이후 저장소)
          ]
        }
      }
    }

    policy_arn = data.aws_iam_policy.admin_access.arn
  }
}