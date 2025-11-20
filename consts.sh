#!/bin/bash
###############################################################
# Copyright (c) 2024 Huawei Technologies Co., Ltd.
# installer is licensed under Mulan PSL v2.
# You can use this software according to the terms and conditions of the Mulan PSL v2.
# You may obtain a copy of Mulan PSL v2 at:
#          http://license.coscl.org.cn/MulanPSL2
# THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
# EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
# MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
# See the Mulan PSL v2 for more details.
###############################################################

# openFuyao官方helm chart仓
FUYAO_REPO="oci://cr.openfuyao.cn/charts"
# openFuyao官方harbor仓
FUYAO_RGISTRY="cr.openfuyao.cn/openfuyao"

OPENFUYAO="openFuyao"

CM_PATCH_NAME="patch-config"
CM_PATCH_NAMESPACE="openfuyao-system-controller"

OPENFUYAO_IMAGE_TAG="latest"
OPENFUYAO_CHART_VERSION="0.0.0-latest"

# 导出的image存放路径
IMAGE_PATH="image"
# 下载的chart存放路径
CHART_PATH="chart"
# 下载的扩展组件chart存放路径
ADDON_CHART_PATH="/root/addon_chart"
# oauth-webhook tls 路径
OAUTH_WEBHOOK_CHART_PATH="oauth-webhook-tls"
OAUTH_WEBHOOK_TLS="oauth-webhook-tls"

# oauth-webhook 配置文件configmap名称
OAUTH_WEBHOOK_CONFIG_YAML_CM="oauth-webhook-config-yaml"

# openfuyao管理面命名空间
OPENFUYAO_SYSTEM_NAMESPACE="openfuyao-system"
OPENFUYAO_SYSTEM_CONTROLLER_NAMESPACE="openfuyao-system-controller"
SESSION_SECRET_NAMESPACE="session-secret"
INGRESS_NGINX_NAMESPACE="ingress-nginx"
MONITOR_NAMESPACE="monitoring"

# oauth-webhook release name
OAUTH_WEBHOOK_RELEASE_NAME="oauth-webhook"
# oauth-server release name
OAUTH_SERVER_RELEASE_NAME="oauth-server"
# console-website release name
CONSOLE_WEBSITE_RELEASE_NAME="console-website"
# monitoring-service release name
MONITORING_SERVICE_RELEASE_NAME="monitoring-service"
# console-service release name
CONSOLE_SERVICE_RELEASE_NAME="console-service"
# marketplace_service release name
MARKETPLACE_SERVICE_RELEASE_NAME="marketplace-service"
# application-management-service release name
APPLICATION_MANAGEMENT_SERVICE_RELEASE_NAME="application-management-service"
# plugin-management-service release name
PLUGIN_MANAGEMENT_SERVICE_RELEASE_NAME="plugin-management-service"
# user-management-operator release name
USER_MANAGEMENT_OPERATOR_RELEASE_NAME="user-management-operator"
# local-harbor release name
HARBOR_RELEASE_NAME="local-harbor"
# web-terminal-service release name
WEB_TERMINAL_SERVICE_RELEASE_NAME="web-terminal-service"

#installer-website release name
INSTALLER_WEBSITE_RELEASE_NAME="installer-website"
#installer-service release name
INSTALLER_SERVICE_RELEASE_NAME="installer-service"

INSTALLER_WEBSITE_CHART_NAME="installer-website"
INSTALLER_SERVICE_CHART_NAME="installer-service"

INSTALLER_SERVICE="installer-service"
INSTALLER_WEBSITE="installer-website"


# oauth-webhook chart name
OAUTH_WEBHOOK_CHART_NAME="oauth-webhook"
# oauth-server chart name
OAUTH_SERVER_CHART_NAME="oauth-server"
# console-website chart name
CONSOLE_WEBSITE_CHART_NAME="console-website"
# monitoring-service chart name
MONITORING_SERVICE_CHART_NAME="monitoring-service"
# console-service chart name
CONSOLE_SERVICE_CHART_NAME="console-service"
# marketplace-service chart name
MARKETPLACE_SERVICE_CHART_NAME="marketplace-service"
# application-management-service chart name
APPLICATION_MANAGEMENT_SERVICE_CHART_NAME="application-management-service"
# plugin-management-service chart name
PLUGIN_MANAGEMENT_SERVICE_CHART_NAME="plugin-management-service"
# user-management-operator chart name
USER_MANAGEMENT_OPERATOR_CHART_NAME="user-management-operator"
# harbor chart name
HARBOR_CHART_NAME="harbor"
# web-terminal-service chart name
WEB_TERMINAL_SERVICE_CHART_NAME="web-terminal-service"

CONSOLE_SERVICE="console-service"
CONSOLE_WEBSITE="console-website"
MARKETPLACE_SERVICE="marketplace-service"
APPLICATION_MANAGEMENT_SERVICE="application-management-service"
PLUGIN_MANAGEMENT_SERVICE="plugin-management-service"
LOCAL_HARBOR="local-harbor"
OAUTH_SERVER="oauth-server"
OAUTH_WEBHOOK="oauth-webhook"
MONITORING_SERVICE="monitoring-service"
USER_MANAGEMENT_OPERATOR="user-management-operator"
WEB_TERMINAL_SERVICE="web-terminal-service"
INGRESS_NGINX_CONTROLLER="ingress-nginx-controller"
PROMETHEUS="prometheus"
METRICS_SERVER="metrics-server"
LABEL_KEY="fuyao-harbor-local-install-node"
INGRESS_NGINX_TLS_SECRET="ingress-nginx-tls"
INGRESS_NGINX_FRONT_TLS_SECRET="ingress-nginx-front-tls"

FUYAO_WEBHOOK_PATH="/etc/kubernetes/webhook"
FUYAO_CERTS_PATH="pki"
DNS_3_SUFFIX="svc"
DNS_4_SUFFIX="svc.cluster.local"
OPENFUYAO_SYSTEM_ROOT_CA_SECRET="openfuyao-system-root-ca"

LOCAL_HARBOR_HOST="https://local-harbor.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local"
OAUTH_SERVER_HOST="https://oauth-server.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:9096"
CONSOLE_SERVICE_HOST="https://console-service.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:443"
MONITORING_HOST="https://monitoring-service.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:443"
MONITORING_HOST_HTTP="http://monitoring-service.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:80"
CONSOLE_WEBSITE_HOST="https://console-website.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:80"
CONSOLE_WEBSITE_HOST_HTTP="http://console-website.${OPENFUYAO_SYSTEM_NAMESPACE}.svc.cluster.local:80"
