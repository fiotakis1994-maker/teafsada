# Root directory : {{.ProjectName}}

Root directory contains the backbone of the {{.ProjectName}} project instance. For the momment it contains 2 folders `crds` and `argo`. 

* As the name indicates the `crds` forlder cotains the third party `Custom Resource Definitions` that come with integrated software tools such as Percona Operator, Strimzi Operator, Rollouts operator etc. 

* On the other hand the argo directory contains argocd related resources such as AppOfApps appset, argo projects, applications etc.

> Feel free to add similar group of resources.