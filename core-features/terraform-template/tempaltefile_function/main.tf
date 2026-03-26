provider "aws" {
  region = "eu-central-1"
}

resource "aws_iam_policy" "default" {


  policy = templatefile("${path.module}/policy.tpl", {
    name = "Rahul Wagh - aws_iam-policy"
  })
}

output "policy" {
  value = "${aws_iam_policy.default.policy}"
}
