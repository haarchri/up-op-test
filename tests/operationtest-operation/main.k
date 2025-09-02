import models.io.upbound.dev.meta.v1alpha1 as metav1alpha1
import models.io.k8s.api.core.v1 as corev1

_items = [
    metav1alpha1.OperationTest{
        metadata.name: "operation"
        spec= {
            operationPath: "operations/operation/op.yaml"
            assertResources: [
                corev1.ConfigMap{
                    metadata: {
                        name: "cool-map"
                        namespace: "default"
                    }
                    data: {
                        coolData: "I'm cool!xxxxx"
                    }
                }
            ]
            timeoutSeconds: 60
        }
    }
]
items= _items
