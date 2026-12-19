# WordPress and MariaDB

This chart deploys one WordPress pod and one MariaDB StatefulSet, using the Docker Official WordPress and MariaDB images. Both data volumes use the `gp3` EBS CSI StorageClass.

Before syncing the Argo CD Application:

1. Install the EBS CSI add-on with Terraform and apply `argocd/gp3-storageclass.yaml`.
2. Create the `wordpress` namespace and the `wordpress-db-auth` Secret in that namespace. The Secret must contain `mariadb-root-password` and `mariadb-password` keys. Keep the values outside Git.
3. Replace `ingress.certificateArn` in `values.yaml` with an ACM certificate ARN for `site.synergymyanmar.com` in `ap-southeast-2`.
4. Push the chart and `argocd/wordpress.yaml` to the `master` branch. Apply `argocd/wordpress.yaml` once to create the Argo CD Application, then sync it in Argo CD.

The MariaDB password values are used only when its data directory is first initialized. Changing the Kubernetes Secret later does not change passwords inside an existing database; update the database user password and Secret together.
