# AWS EKS Deployment Project

This project automates the deployment of an AWS EKS cluster with two Spot worker nodes, a 2048 game application, and a separate monitoring stack.

AWS credentials (Access Key ID and Secret Access Key) are stored in GitHub repository secrets. All resources are deployed into the AWS account associated with the configured credentials.

## 1. EKS Cluster

Use the following GitHub Actions workflows to plan, deploy, and destroy the EKS infrastructure:

- **Terraform Plan**
- **Terraform Apply**
- **Terraform Destroy**

Terraform creates a new VPC, an EKS cluster inside that VPC, and all required AWS resources for the cluster.

The EKS cluster is configured with two Spot worker nodes.

## 2. 2048 Game Application

Use the following GitHub Actions workflows to plan, deploy, and destroy the application:

- **Plan Application**
- **Deploy Application**
- **Destroy Application**

The application is deployed using a Helm chart and the following Docker image:

`binetsky/game2048:v0.0.2`

The application is exposed through an AWS Application Load Balancer (ALB) using Kubernetes Ingress.

## 3. Monitoring

Use the following GitHub Actions workflows to plan, deploy, and destroy the monitoring stack:

- **Terraform Monitoring Plan**
- **Terraform Monitoring Apply**
- **Terraform Monitoring Destroy**

The monitoring stack is deployed separately from the EKS cluster and includes:

- Grafana
- Prometheus
- Node Exporter
- Kube State Metrics

The components are configured to work together. Grafana is configured with Prometheus as its default data source and includes several preconfigured dashboards for monitoring Kubernetes and node metrics.

## 4. Domain, DNS and SSL Configuration

The domain `yuradasmeta.site` was purchased through Namecheap and transferred to a newly created AWS Route 53 hosted zone.

An AWS Certificate Manager (ACM) certificate was created for:

- `yuradasmeta.site`
- `*.yuradasmeta.site`

The certificate was validated using DNS records in Route 53.

The following DNS records were manually configured as Alias records pointing to the automatically created Application Load Balancer:

- `yuradasmeta.site`
- `grafana.yuradasmeta.site`

The ALB is automatically created when either the 2048 application or Grafana is deployed first. Both applications use Kubernetes Ingress resources and share the same ALB through an AWS Load Balancer Controller IngressGroup.

Both applications are accessible over HTTPS:

- **2048 Game:** https://yuradasmeta.site
- **Grafana:** https://grafana.yuradasmeta.site

## 5. Grafana Credentials

- **Username:** `admin`
- **Password:** Automatically generated during Grafana deployment and stored in the Kubernetes Secret named `grafana` in the `monitoring` namespace.

To retrieve the password, run:

```bash
kubectl get secret grafana -n monitoring \
  -o jsonpath="{.data.admin-password}" | base64 --decode
```

The password is Base64-encoded in the Kubernetes Secret and must be decoded to obtain the actual password.
