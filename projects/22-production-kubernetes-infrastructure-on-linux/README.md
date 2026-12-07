# Project 22 · Production Kubernetes Infrastructure on Linux

## 1. Prepare your lab

Open Chapter 24 and prepare the lab described there before using the companion files.

## 2. Use the companion files

Use these files with Chapter 24. Use the [lab architecture](diagrams/lab-architecture.svg) to trace an HTTP request from the administration host through the worker NodePort, NGINX Gateway Fabric, the HTTPRoute, the Service and the application pods.

### Trace the request as you build

1. Begin at the administration host. In the chapter’s access checks, confirm you can reach the Kubernetes API from this machine.
2. At the Gateway steps, use the diagram to locate the worker NodePort and the NGINX Gateway Fabric data plane. Discover the worker address and HTTP NodePort using the book’s commands. Use those values when the chapter asks you to send the request.
3. Follow the request through the Gateway and HTTPRoute to the application Service and pods. When the route does not answer, check the HTTPRoute’s acceptance and reference status before investigating the application.

The diagram is the companion download for this project. Build the scripts and manifests from the listings in Chapter 24.

## 3. Verify your result

From the separate administration host, confirm that the request reaches the project application. During the network policy steps, verify that the Gateway still reaches the application, that the unauthorized test pod is blocked, and that the rollback restores the expected behavior. Follow the book’s monitoring, worker recovery and teardown checkpoints.
