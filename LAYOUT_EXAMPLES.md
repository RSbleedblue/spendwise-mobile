# Layout System in Flutter (Like React's Outlet)

## 🎯 Concept

In React, you use `<Outlet>` to render child routes inside a layout. In Flutter, you can achieve the same with:

1. **Layout Widget** (Simple) - Like a React Layout component
2. **GoRouter** (Advanced) - Like React Router with nested routes

---

## 📦 Approach 1: Layout Widget (Simple - Recommended for Learning)

### How It Works

Just like React:
```jsx
// React
<Layout>
  <Outlet /> {/* Child routes render here */}
</Layout>
```

```dart
// Flutter
AppLayout(
  child: YourScreenContent(), // Your content renders here
)
```

### Example Usage

#### Screen 1: Login Screen
```dart
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Login',
      showBackButton: true, // Shows back button
      child: YourLoginForm(), // Your content
    );
  }
}
```

#### Screen 2: Sign Up Screen
```dart
class SignUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Sign Up',
      showBackButton: true, // Same layout, different content
      child: YourSignUpForm(),
    );
  }
}
```

#### Screen 3: Profile Screen
```dart
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Profile',
      showBackButton: true,
      actions: [ // Optional: Add buttons to AppBar
        IconButton(icon: Icon(Icons.settings), onPressed: () {}),
      ],
      child: YourProfileContent(),
    );
  }
}
```

### Benefits

✅ **Reusable** - Same layout for multiple screens  
✅ **Consistent** - All screens have same back button style  
✅ **Easy** - Just wrap your content  
✅ **Flexible** - Can customize title, actions, etc.

---

## 🚀 Approach 2: GoRouter (Advanced - Like React Router)

### Setup

1. Add `go_router` package:
```yaml
dependencies:
  go_router: ^14.0.0
```

2. Create routes with nested layouts:

```dart
final router = GoRouter(
  routes: [
    // Layout route (like React's Layout route)
    GoRoute(
      path: '/auth',
      builder: (context, state) => const AuthLayout(), // Layout wrapper
      routes: [
        // Child routes (like <Outlet>)
        GoRoute(
          path: 'login',
          builder: (context, state) => const LoginContent(),
        ),
        GoRoute(
          path: 'signup',
          builder: (context, state) => const SignUpContent(),
        ),
      ],
    ),
  ],
);
```

### AuthLayout Example

```dart
class AuthLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Authentication'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: GoRouter.of(context).routerDelegate.currentConfiguration
          .routes // This is like <Outlet>
    );
  }
}
```

---

## 📝 Quick Comparison

| Feature | React | Flutter (Layout Widget) | Flutter (GoRouter) |
|---------|------|------------------------|-------------------|
| Layout Component | `<Layout>` | `AppLayout()` | `GoRoute` with builder |
| Child Content | `<Outlet />` | `child` parameter | Nested routes |
| Navigation | `useNavigate()` | `Navigator.push()` | `context.go()` |
| Route Config | `createBrowserRouter` | Manual navigation | `GoRouter` config |

---

## 🎓 Recommended Approach

**For Learning**: Start with **Layout Widget** (Approach 1)
- Easier to understand
- Similar to React patterns
- Good for small to medium apps

**For Production**: Consider **GoRouter** (Approach 2)
- Better for complex routing
- URL-based navigation
- Deep linking support
- More like React Router

---

## 💡 Tips

1. **Create different layouts** for different sections:
   - `AppLayout` - For main app screens
   - `AuthLayout` - For login/signup screens
   - `OnboardingLayout` - For onboarding flow

2. **Pass custom actions** to layout:
   ```dart
   AppLayout(
     title: 'Settings',
     actions: [
       IconButton(icon: Icon(Icons.save), onPressed: () {}),
     ],
     child: SettingsContent(),
   )
   ```

3. **Conditional back button**:
   ```dart
   AppLayout(
     showBackButton: canGoBack, // Control visibility
     child: Content(),
   )
   ```

---

**The Layout Widget approach is perfect for learning and works just like React's Outlet! 🎉**

