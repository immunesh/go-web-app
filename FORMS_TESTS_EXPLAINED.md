# internal/forms/forms_test.go — Line-by-line explanation

This guide explains every line in `internal/forms/forms_test.go` in plain English, with simple examples. It will help you understand what each test is checking and why.

---

## Imports and package

```go
package forms

import (
	"net/url"
	"testing"
)
```

- `package forms`: These tests belong to the `forms` package.
- `import "net/url"`: We use `url.Values` to simulate form data (key/value pairs) like an HTML form submission.
- `import "testing"`: Provides Go’s test framework (`t *testing.T`).

Think of `url.Values` as a simple in-memory form — you can say “add field 'email' with value 'john@doe.com'”.

---

## Test 1: TestForm_Valid

```go
func TestForm_Valid(t *testing.T) {
	postedValues := url.Values{}
	form := New(postedValues)

	isValid := form.Valid()
	if !isValid {
		t.Error("got invalid when should have been valid")
	}
}
```

- `postedValues := url.Values{}`: Start with an empty set of form fields.
- `form := New(postedValues)`: Create a new `Form` wrapper around those values.
- `isValid := form.Valid()`: Ask the form if it’s valid. With no rules added (no required fields, no min lengths, etc.), an empty form is considered valid.
- `if !isValid { ... }`: If it says invalid, that’s a mistake; fail the test with a clear message.

Layman example: You have a form with no rules. An empty submission should pass because you didn’t ask for anything specific.

---

## Test 2: TestForm_Required

```go
func TestForm_Required(t *testing.T) {
	postedValues := url.Values{}
	form := New(postedValues)

	form.Required("a", "b", "c")
	if form.Valid() {
		t.Error("form shows valid when required fields are missing")
	}

	postedValues = url.Values{}
	postedValues.Add("a", "a")
	postedValues.Add("b", "b")
	postedValues.Add("c", "c")

	form = New(postedValues)
	form.Required("a", "b", "c")
	if !form.Valid() {
		t.Error("shows does not have required fields when it does")
	}
}
```

First half (missing fields):
- Start empty again.
- `form.Required("a", "b", "c")`: Mark fields `a`, `b`, and `c` as required.
- `if form.Valid() { ... }`: Since those fields are missing, `Valid()` should be false. If it’s true, the test fails.

Second half (all fields present):
- Recreate `postedValues` and add values for `a`, `b`, and `c`.
- Create a new form and mark the same required fields.
- Now `form.Valid()` should be true. If not, fail the test.

Layman example: Imagine a signup form requires name, email, and password. If any is missing, the form is invalid; if all are present, it’s valid.

---

## Test 3: TestForm_Has

```go
func TestForm_Has(t *testing.T) {
	postedValues := url.Values{}
	form := New(postedValues)

	has := form.Has("whatever")
	if has {
		t.Error("form shows has field when it does not")
	}

	postedValues = url.Values{}
	postedValues.Add("a", "a")
	form = New(postedValues)

	has = form.Has("a")
	if !has {
		t.Error("shows form does not have field when it should")
	}
}
```

- Start with an empty form.
- `form.Has("whatever")` should return false because the field isn’t there.
- Then build a new form with field `a = "a"`.
- `form.Has("a")` should return true now.

Layman example: Asking “Does this form contain a phone number?” If the user didn’t type one, answer is no; if they did, answer is yes.

---

## Test 4: TestForm_MinLength

```go
func TestForm_MinLength(t *testing.T) {
	postedValues := url.Values{}
	form := New(postedValues)

	form.MinLength("x", 10)
	if form.Valid() {
		t.Error("form shows min length for non-existent field")
	}

	isError := form.Errors.Get("x")
	if isError == "" {
		t.Error("should have an error but did not get one")
	}

	postedValues = url.Values{}
	postedValues.Add("some_field", "some value")
	form = New(postedValues)

	form.MinLength("some_field", 100)
	if form.Valid() {
		t.Error("shows min length of 100 met when data is shorter")
	}

	postedValues = url.Values{}
	postedValues.Add("another_field", "abc123")
	form = New(postedValues)

	form.MinLength("another_field", 1)
	if !form.Valid() {
		t.Error("shows min length of 1 is not met when it is")
	}

	isError = form.Errors.Get("another_field")
	if isError != "" {
		t.Error("should not have an error but got one")
	}
}
```

Case 1 — Nonexistent field:
- Empty form; call `MinLength("x", 10)`.
- Since `x` doesn’t exist, the form should be invalid.
- Check that an error message exists for `x`.

Case 2 — Too short:
- Provide `some_field = "some value"` (length is much less than 100).
- `MinLength("some_field", 100)` should fail and make the form invalid.

Case 3 — Long enough:
- Provide `another_field = "abc123"` (length 6).
- Require min length 1 — should pass; the form should be valid and no error for `another_field`.

Layman example: If a password must be at least 8 characters, a blank or 3-letter password fails; a 10-letter password passes.

---

## Test 5: TestForm_IsEmail

```go
func TestForm_IsEmail(t *testing.T) {
	postedValues := url.Values{}
	form := New(postedValues)

	form.IsEmail("x")
	if form.Valid() {
		t.Error("form shows valid email for non-existent field")
	}

	postedValues = url.Values{}
	postedValues.Add("email", "me@here.com")
	form = New(postedValues)

	form.IsEmail("email")
	if !form.Valid() {
		t.Error("got an invalid email when we should not have")
	}

	postedValues = url.Values{}
	postedValues.Add("email", "x")
	form = New(postedValues)

	form.IsEmail("email")
	if form.Valid() {
		t.Error("got valid for invalid email address")
	}
}
```

Case 1 — Field missing:
- Empty form; run `IsEmail("x")`.
- Since `x` isn’t present, validation should fail.

Case 2 — Valid email:
- Set `email = "me@here.com"`.
- `IsEmail("email")` should pass; form should be valid.

Case 3 — Invalid email:
- Set `email = "x"` (not a valid email format).
- `IsEmail("email")` should fail; form should be invalid.

Layman example: If a field must be a proper email, something like `john@example.com` passes, but just `john` fails.

---

## Quick reference of helpers used

- `url.Values` — a map-like type for form fields: `values.Add("name", "John")`.
- `New(values)` — constructs your form wrapper around those values.
- `form.Valid()` — returns true if no validations have added errors.
- `form.Required("a", "b")` — marks these fields as required.
- `form.Has("field")` — checks if a field exists and is not empty.
- `form.MinLength("field", n)` — requires a minimum length.
- `form.IsEmail("field")` — requires a valid email format.
- `form.Errors.Get("field")` — retrieves any error message recorded for the field.

---

## Mental model

1) Build a fake form submission (`url.Values`).  
2) Wrap it as a `Form` with `New`.  
3) Apply validation rules (`Required`, `MinLength`, `IsEmail`, etc.).  
4) Check `form.Valid()` and specific error messages if needed.  

If any rule fails, `Valid()` becomes false and the error is recorded under `form.Errors`.

---

## Tiny sandbox examples

```go
values := url.Values{}
values.Add("username", "alice")
f := New(values)
f.Required("username")     // ok
f.MinLength("username", 3) // ok ("alice" is 5)
if !f.Valid() { /* unexpected */ }
```

```go
values := url.Values{}
f := New(values)
f.Required("password")   // missing!
if f.Valid() { /* unexpected; should be invalid */ }
```

```go
values := url.Values{"email": {"bad"}}
f := New(values)
f.IsEmail("email")       // invalid format
if f.Valid() { /* unexpected; should be invalid */ }
```

---

That’s the entire `forms_test.go` explained line-by-line, with the intent behind each check and relatable examples.

