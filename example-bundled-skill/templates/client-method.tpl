# Client Method Template

## TypeScript

```typescript
async {{METHOD_NAME}}({{PARAMETERS}}): Promise<{{RETURN_TYPE}}> {
  return this.request<{{RETURN_TYPE}}>({
    method: '{{HTTP_METHOD}}',
    url: '{{ENDPOINT_PATH}}',
    {{#if HAS_BODY}}
    data: {{BODY_PARAM}},
    {{/if}}
    {{#if IS_IDEMPOTENT}}
    retryable: true,
    {{/if}}
    {{#if CUSTOM_TIMEOUT}}
    timeout: {{TIMEOUT_VALUE}},
    {{/if}}
  });
}
```

## Python

```python
def {{METHOD_NAME}}(self, {{PARAMETERS}}) -> {{RETURN_TYPE}}:
    """{{METHOD_DESCRIPTION}}"""
    return self._request(
        method='{{HTTP_METHOD}}',
        path='{{ENDPOINT_PATH}}',
        {{#if HAS_BODY}}
        json={{BODY_PARAM}},
        {{/if}}
    )
```

## Usage Example

```typescript
// Create a new user
const user = await client.createUser({
  name: 'John Doe',
  email: 'john@example.com'
});

// Get user by ID
const user = await client.getUser('user-123');

// Update user
const updated = await client.updateUser('user-123', {
  name: 'Jane Doe'
});

// Delete user
await client.deleteUser('user-123');
```