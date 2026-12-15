# Integrate PassyTKE

Register the shared Core REST client once at app startup. TKE uses the same REST client, authentication parameters, and API version as the Passy environment that hosts the TKE services.

```swift
import PassyAbstractions
import PassyCore

let restClient = RestClient()
SingletonInstancesBag.add(instance: restClient, forType: RestClient.self)
```

## Read elevator status

Pass the environment's `SmartkeysServiceUris` and the UUID of an elevator object the signed-in user can access.

```swift
import Foundation
import PassyCore
import PassyTKE

func loadElevatorStatus(objectID: UUID,
                        baseServiceUris: SmartkeysServiceUris,
                        authentication: IAuthenticationParameters,
                        apiVersion: WebAPIVersion) async throws -> ServiceOperationResult<TKEStatusResponse?>? {
    let tkeServiceUris = TKEServiceUris.from(baseServiceUris: baseServiceUris)
    let service = TKEHardwareService(tkeServiceUris: tkeServiceUris)
    return try await service.getStatusAsync(objectID: objectID,
                                            statusID: nil,
                                            beforeDate: nil,
                                            authenticationParameters: authentication,
                                            webAPIVersion: apiVersion)
}
```

Handle thrown errors and check that the returned operation exists and `isSucceeded` is true. Unwrap the status response before displaying it. On service failures, use `code`, `httpStatusCode`, and `error` to diagnose the request.

Use `TKEHardwareService.getHistoryStatusAsync` for history. On iOS and Mac Catalyst, use `TKEHardwareRealtimeHandler` if the integration also needs live updates.
