# Istio
## 

## [Istio Bugs(>=1.8.0)](https://istio.io/latest/docs/releases/bugs/)
*[istioctl][1]* produce an archive containing all of the relevant state
```
istioctl bug-report [--context <CONTEXT> --include ns1,ns2...]
```
**[istioctl][1]** Output of istioctl analyze:
```
istioctl analyze --all-namespaces
```
Get all Istio configuration artifacts:
```
kubectl get istio-io --all-namespaces -o yaml
```
Search [documentation issue database][2]

[1]: https://istio.io/latest/docs/reference/commands/istioctl/
[2]: https://github.com/istio/istio.io/issues/