variable "IMAGE_NAME" {
  default = "sinfallas/base-sast-opengrep"
}

variable "OPENGREP_VERSION" {
  default = "2.2.0"
}

variable "DEBIAN_DISTRO" {
  default = "trixie-slim"
}

variable "BUILD_DATE" {
  default = ""
}

variable "HOST_PLATFORM" {
  default = "linux/amd64"
}

variable "PLATFORMS" {
  default = "linux/amd64,linux/arm64"
}

group "default" {
  targets = ["validate"]
}

target "_common" {
  context    = "."
  dockerfile = "Dockerfile"
  pull       = true
  args = {
    DEBIAN_DISTRO    = DEBIAN_DISTRO
    OPENGREP_VERSION = OPENGREP_VERSION
    BUILD_DATE       = BUILD_DATE != "" ? BUILD_DATE : timestamp()
  }
}

target "validate" {
  inherits  = ["_common"]
  platforms = [HOST_PLATFORM]
  tags      = ["${IMAGE_NAME}:validate"]
  output    = ["type=docker,compression=uncompressed"]
}

target "validate-arm64" {
  inherits  = ["_common"]
  platforms = ["linux/arm64"]
  tags      = ["${IMAGE_NAME}:validate-arm64"]
  output    = ["type=docker,compression=uncompressed"]
}

target "release" {
  inherits  = ["_common"]
  platforms = split(",", PLATFORMS)
  tags = [
    "${IMAGE_NAME}:${OPENGREP_VERSION}",
    "${IMAGE_NAME}:latest",
  ]
}
