# Notice

`openapi.yaml` (the admin API) and `store.yaml` in this folder are Medusa's description of the API of its server, copied unchanged
from the files `www/apps/api-reference/specs/admin/openapi.full.yaml` and `.../specs/store/openapi.full.yaml` on
`develop` of https://github.com/medusajs/medusa. The weekly update (`.github/workflows/update.yml`) copies them again, from the addresses in `source.json`, so the history of each file says when its copy was made.
The repository's licence, unchanged from `LICENSE` there, is in `LICENSE`: MIT, except for the Enterprise Edition
materials that `ENTERPRISE-LICENSE.md` names, of which these files are not part. The update stops when that text
changes.

## Corrections

The generator reads the two files joined, with the corrections of `profile.json`. Each follows the server's own code
at commit `2ad5c3f6c30e59e89a9ea70b70bba53ae5296e52`, in `packages/medusa/src/api` unless another folder is named.

| Correction | Source |
|---|---|
| `POST /auth/session` answers with `user` as the authentication context, not as a user or a customer | `auth/session/route.ts`; `packages/core/types/src/http-request.ts` (`AuthContext`) |
| A login may also state `mfa_required`, `mfa_challenge`, `verification_required` and `verification` | `auth/utils/generate-jwt-token.ts`; `packages/core/types/src/auth/common/mfa.ts`, `verification.ts` |
| Both workflow subscriptions send server-sent events of one shape | `admin/workflows-executions/[workflow_id]/subscribe/route.ts` and `[transaction_id]/subscribe/route.ts` |
| The tax lines and adjustments of a cart line item are their base types | the description's own `BaseLineItemTaxLine` and `BaseLineItemAdjustment`, which its override left without types |
| The routes under `/auth` that both files state lose their tags and code samples, which differ | the description |
| `POST /store/carts/{id}/shipping-methods` takes one shipping method or an array of them, where the description asks for a value that is an array and an object at once (server commit `15f04e74b17149bd7dd6eaaa5918def52d85d74b`) | `store/carts/validators.ts` (`StoreAddCartShippingMethods`); `store/carts/[id]/shipping-methods/route.ts` |
