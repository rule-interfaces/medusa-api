# Notice

`admin.yaml` and `store.yaml` in this folder are Medusa's description of the API of its server, copied from the
files `www/apps/api-reference/specs/versions/2.25.5/admin/openapi.full.yaml` and
`.../2.25.5/store/openapi.full.yaml` of https://github.com/medusajs/medusa at commit
`2ad5c3f6c30e59e89a9ea70b70bba53ae5296e52` (28 December 2026). They were copied on 28 December 2026; 2.25.5 was
then the newest version the folder `versions` held. The repository's licence, unchanged from that commit, is in
`LICENSE`: MIT, except for the Enterprise Edition materials that `ENTERPRISE-LICENSE.md` names, of which these
files are not part.

The files were not changed: they are byte-identical to the vendor's
(SHA-256 `8d02011c75945946d211efd2ea57fe7e285ab213276a35574fcbe089c9a36756` and
`3fb19adcf1a3698735e8657f663424dc1ed3a832bfe7e38ea76fb2d61703a1e1`).

## Corrections

The generator reads the two files joined, with the corrections of `profile.json`. Each follows the server's own code
at the same commit, in `packages/medusa/src/api` unless another folder is named.

| Correction | Source |
|---|---|
| `POST /auth/session` answers with `user` as the authentication context, not as a user or a customer | `auth/session/route.ts`; `packages/core/types/src/http-request.ts` (`AuthContext`) |
| A login may also state `mfa_required`, `mfa_challenge`, `verification_required` and `verification` | `auth/utils/generate-jwt-token.ts`; `packages/core/types/src/auth/common/mfa.ts`, `verification.ts` |
| Both workflow subscriptions send server-sent events of one shape | `admin/workflows-executions/[workflow_id]/subscribe/route.ts` and `[transaction_id]/subscribe/route.ts` |
| The tax lines and adjustments of a cart line item are their base types | the description's own `BaseLineItemTaxLine` and `BaseLineItemAdjustment`, which its override left without types |
| The routes under `/auth` that both files state lose their tags and code samples, which differ | the description |
