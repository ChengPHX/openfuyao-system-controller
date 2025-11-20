#!/bin/bash
###############################################################
# Copyright (c) 2025 Huawei Technologies Co., Ltd.
# installer is licensed under Mulan PSL v2.
# You can use this software according to the terms and conditions of the Mulan PSL v2.
# You may obtain a copy of Mulan PSL v2 at:
#          http://license.coscl.org.cn/MulanPSL2
# THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
# EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
# MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
# See the Mulan PSL v2 for more details.
###############################################################

source ./log.sh
source ./consts.sh

# === 配置 ===
CONFIGMAP_NAME="patch-config"
NAMESPACE="openfuyao-system-controller"
CM_KEY="patch-data"

# 临时文件
TEMP_YAML="/tmp/openfuyao-cm-data.yaml"

# === 1. 从 ConfigMap 提取 cm.yaml 内容 ===
# 使用 kubectl 获取原始 YAML 字符串（注意：ConfigMap 中是多行字符串，直接输出即可）
# 转义 key 中的点
ESCAPED_KEY=$(echo "$CM_KEY" | sed 's/\./\\./g')
kubectl get configmap "$CONFIGMAP_NAME" -n "$NAMESPACE" -o jsonpath="{.data.$ESCAPED_KEY}" > "$TEMP_YAML"

# 提取 harbor
HARBOR_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "harbor") | .tagVersion' "$TEMP_YAML")
LOCAL_HARBOR_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "harbor") | .chartVersion' "$TEMP_YAML")

# 提取 oauth-webhook
OAUTH_WEBHOOK_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "oauth-webhook") | .tagVersion' "$TEMP_YAML")
OAUTH_WEBHOOK_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "oauth-webhook") | .chartVersion' "$TEMP_YAML")

# 提取 oauth-server
OAUTH_SERVER_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "oauth-server") | .tagVersion' "$TEMP_YAML")
OAUTH_SERVER_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "oauth-server") | .chartVersion' "$TEMP_YAML")

# 提取 console-website
CONSOLE_WEBSITE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "console-website") | .tagVersion' "$TEMP_YAML")
CONSOLE_WEBSITE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "console-website") | .chartVersion' "$TEMP_YAML")

# 提取 monitoring-service
MONITORING_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "monitoring-service") | .tagVersion' "$TEMP_YAML")
MONITORING_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "monitoring-service") | .chartVersion' "$TEMP_YAML")

# 提取 console-service
CONSOLE_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "console-service") | .tagVersion' "$TEMP_YAML")
CONSOLE_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "console-service") | .chartVersion' "$TEMP_YAML")

# 提取 marketplace-service
MARKETPLACE_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "marketplace-service") | .tagVersion' "$TEMP_YAML")
MARKETPLACE_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "marketplace-service") | .chartVersion' "$TEMP_YAML")

# 提取 application-management-service
APPLICATION_MANAGEMENT_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "application-management-service") | .tagVersion' "$TEMP_YAML")
APPLICATION_MANAGEMENT_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "application-management-service") | .chartVersion' "$TEMP_YAML")

# 提取 plugin-management-service
PLUGIN_MANAGEMENT_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "plugin-management-service") | .tagVersion' "$TEMP_YAML")
PLUGIN_MANAGEMENT_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "plugin-management-service") | .chartVersion' "$TEMP_YAML")

# 提取 user-management-operator
USER_MANAGEMENT_OPERATOR_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "user-management-operator") | .tagVersion' "$TEMP_YAML")
USER_MANAGEMENT_OPERATOR_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "user-management-operator") | .chartVersion' "$TEMP_YAML")

# 提取 web-terminal-service
WEB_TERMINAL_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "web-terminal-service") | .tagVersion' "$TEMP_YAML")
WEB_TERMINAL_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "web-terminal-service") | .chartVersion' "$TEMP_YAML")

# 提取 installer-service
INSTALLER_SERVICE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "installer-service") | .tagVersion' "$TEMP_YAML")
INSTALLER_SERVICE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "installer-service") | .chartVersion' "$TEMP_YAML")

# 提取 installer-website
INSTALLER_WEBSITE_IMAGE_TAG=$(yq eval '.openFuyaoCharts[] | select(.name == "installer-website") | .tagVersion' "$TEMP_YAML")
INSTALLER_WEBSITE_CHART_VERSION=$(yq eval '.openFuyaoCharts[] | select(.name == "installer-website") | .chartVersion' "$TEMP_YAML")

# === 新增：从 openFuyaoImagesTag 提取镜像版本 ===
OAUTH_PROXY_IMAGE_TAG=$(yq eval '.openFuyaoImagesTag[] | select(.name == "oauth-proxy") | .version // ""' "$TEMP_YAML")
KUBECTL_OPENFUYAO_IMAGE_TAG=$(yq eval '.openFuyaoImagesTag[] | select(.name == "kubectl-openfuyao") | .version // ""' "$TEMP_YAML")
BUSY_BOX_IMAGE_TAG=$(yq eval '.openFuyaoImagesTag[] | select(.name == "busy-box") | .version // ""' "$TEMP_YAML")

info_log "CONSOLE_SERVICE_IMAGE_TAG=$CONSOLE_SERVICE_IMAGE_TAG"
info_log "OAUTH_SERVER_IMAGE_TAG=$OAUTH_SERVER_IMAGE_TAG"
info_log "OAUTH_WEBHOOK_IMAGE_TAG=$OAUTH_WEBHOOK_IMAGE_TAG"
info_log "MONITORING_SERVICE_IMAGE_TAG=$MONITORING_SERVICE_IMAGE_TAG"
info_log "CONSOLE_WEBSITE_IMAGE_TAG=$CONSOLE_WEBSITE_IMAGE_TAG"
info_log "MARKETPLACE_SERVICE_IMAGE_TAG=$MARKETPLACE_SERVICE_IMAGE_TAG"
info_log "APPLICATION_MANAGEMENT_SERVICE_IMAGE_TAG=$APPLICATION_MANAGEMENT_SERVICE_IMAGE_TAG"
info_log "PLUGIN_MANAGEMENT_SERVICE_IMAGE_TAG=$PLUGIN_MANAGEMENT_SERVICE_IMAGE_TAG"
info_log "USER_MANAGEMENT_OPERATOR_IMAGE_TAG=$USER_MANAGEMENT_OPERATOR_IMAGE_TAG"
info_log "HARBOR_IMAGE_TAG=$HARBOR_IMAGE_TAG"
info_log "WEB_TERMINAL_SERVICE_IMAGE_TAG=$WEB_TERMINAL_SERVICE_IMAGE_TAG"
info_log "INSTALLER_WEBSITE_IMAGE_TAG=$INSTALLER_WEBSITE_IMAGE_TAG"
info_log "INSTALLER_SERVICE_IMAGE_TAG=$INSTALLER_SERVICE_IMAGE_TAG"

info_log "OAUTH_PROXY_IMAGE_TAG=$OAUTH_PROXY_IMAGE_TAG"
info_log "KUBECTL_OPENFUYAO_IMAGE_TAG=$KUBECTL_OPENFUYAO_IMAGE_TAG"
info_log "BUSY_BOX_IMAGE_TAG=$BUSY_BOX_IMAGE_TAG"

info_log "OAUTH_WEBHOOK_CHART_VERSION=$OAUTH_WEBHOOK_CHART_VERSION"
info_log "OAUTH_SERVER_CHART_VERSION=$OAUTH_SERVER_CHART_VERSION"
info_log "CONSOLE_WEBSITE_CHART_VERSION=$CONSOLE_WEBSITE_CHART_VERSION"
info_log "MONITORING_SERVICE_CHART_VERSION=$MONITORING_SERVICE_CHART_VERSION"
info_log "CONSOLE_SERVICE_CHART_VERSION=$CONSOLE_SERVICE_CHART_VERSION"
info_log "MARKETPLACE_SERVICE_CHART_VERSION=$MARKETPLACE_SERVICE_CHART_VERSION"
info_log "APPLICATION_MANAGEMENT_SERVICE_CHART_VERSION=$APPLICATION_MANAGEMENT_SERVICE_CHART_VERSION"
info_log "PLUGIN_MANAGEMENT_SERVICE_CHART_VERSION=$PLUGIN_MANAGEMENT_SERVICE_CHART_VERSION"
info_log "USER_MANAGEMENT_OPERATOR_CHART_VERSION=$USER_MANAGEMENT_OPERATOR_CHART_VERSION"
info_log "LOCAL_HARBOR_CHART_VERSION=$LOCAL_HARBOR_CHART_VERSION"
info_log "WEB_TERMINAL_SERVICE_CHART_VERSION=$WEB_TERMINAL_SERVICE_CHART_VERSION"
info_log "INSTALLER_SERVICE_CHART_VERSION=$INSTALLER_SERVICE_CHART_VERSION"
info_log "INSTALLER_WEBSITE_CHART_VERSION=$INSTALLER_WEBSITE_CHART_VERSION"