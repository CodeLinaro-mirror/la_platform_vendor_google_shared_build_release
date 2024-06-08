# Copyright 2024 Google LLC

# Get the directory for this file, and use that instead of a fixed path.
local_dir := $(dir $(lastword $(MAKEFILE_LIST)))

# Attach the flag value definitions to the various release configurations.
$(call declare-release-config, next, $(local_dir)build_config/next.scl)

# TODO: create more release configs if necessary

local_dir :=
