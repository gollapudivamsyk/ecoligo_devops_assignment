This project implements a fully automated pipeline to build, test, package, and deploy a Python FastAPI microservice to AWS EKS using Docker, GitHub Actions CI/CD, AWS ECR, and Helm on EKS.
The overall system is designed to be reliable, cost-efficient, consistently deployed, and developer-friendly.

Docker Image:
1.Uses a Python 3.13 ARM-based slim image optimized for speed and lower cost on AWS Graviton nodes.

Uses the uv package manager instead of pip, enabling extremely fast dependency installation.

Runs FastAPI with Uvicorn, providing a high-performance production API server.

Uses an ultra-lightweight and secure container image, reducing attack surface and improving startup time.

Fully cloud-native and production-ready with compatibility for EKS deployments.

Optimized for EKS ARM nodes, delivering better performance per dollar.
Supports efficient build caching using uv and slim layering to achieve faster rebuilds and smaller images.

The CI pipeline runs automatically whenever a Pull Request is created on the main or dev branch.

CI Pipeline Responsibilities:

Checkout code from the pull request.

Set up Python 3.13 to match the production runtime.

Install dependencies using uv for fast installation.

Run unit tests using “make unittest” to validate code correctness.

Perform linting to ensure code quality (optional but recommended).

Build the Docker image to validate that the container builds successfully.

Test the container startup to ensure Uvicorn loads without errors before allowing the merge.

Continuous Deployment (CD) Pipeline

The CD pipeline runs automatically whenever code is pushed to the main or dev branch.

CD Pipeline Responsibilities:

Build a Docker image using the updated application code.

Tag the image using the Git commit SHA for traceability.

Push the tagged image to AWS ECR.

Update kubeconfig to access the AWS EKS cluster.

Deploy the updated image to EKS using Helm with configurable image parameters.

Wait for rollout completion to ensure the deployment is successful.

Automatically roll back to the previous version if the deployment fails.