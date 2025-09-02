import models.io.upbound.dev.meta.v1alpha1 as metav1alpha1
import models.io.k8s.api.core.v1 as corev1

_items = [
    metav1alpha1.OperationTest{
        metadata.name: "cronoperation"
        spec= {
            operationPath: "operations/cronoperation/cron.yaml"
            assertResources: [
                corev1.ConfigMap{
                    metadata: {
                        name: "cool-map"
                        namespace: "default"
                    }
                    data: {
                        coolData: "I'm cool!"
                    }
                }
            ]
            timeoutSeconds: 60
        }
    }
]
items= _items
