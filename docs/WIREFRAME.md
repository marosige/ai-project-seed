# Wireframe

Low-fidelity sketch of the software. ASCII boxes are fine. The agent treats this as the UI/flow contract.
Reference features by ID from `project.config.yaml`.

## 1. Screen map

```
[Landing] ──► [Sign in] ──► [Dashboard] ──► [Item detail]
                  │                              │
                  └──► [Register]                └──► [Settings]
```

## 2. Screens

### S-01 Sign in  (F-001)

```
┌──────────────────────────────┐
│  Logo                        │
│                              │
│  Email    [________________] │
│  Password [________________] │
│                              │
│  [ Sign in ]   Forgot pwd?   │
│  No account?  Register       │
└──────────────────────────────┘
```

- States: empty, loading, error ("Wrong email or password")
- On success → S-02

### S-02 Dashboard  (F-002)

```
┌───────────────────────────────────────────┐
│ ☰ Logo                       [avatar ▾]   │
├───────────────────────────────────────────┤
│ Last items                    [ + New ]   │
│ ┌───────────────────────────────────────┐ │
│ │ item 1                      12 Dec    │ │
│ │ item 2                      11 Dec    │ │
│ └───────────────────────────────────────┘ │
└───────────────────────────────────────────┘
```

## 3. Core flows

1. **First run:** Landing → Register → Dashboard (empty state)
2. **Daily use:** Sign in → Dashboard → open item → edit → save

## 4. Data model sketch

```
User(id, email, password_hash, created_at)
Item(id, user_id → User, title, body, created_at)
```

## 5. For non-UI software (api / cli / library)

Replace screens with: endpoints or commands, example requests/outputs, error cases.

```
GET /items        → 200 [{id,title}]
POST /items       → 201 {id}  | 422 {errors}
```
