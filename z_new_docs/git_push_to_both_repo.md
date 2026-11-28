You can keep both repositories connected to the same local project. Git supports multiple remotes.

Let's keep:

- **Company:** `origin` → `sparktechagency/mesut_gundogdu_app`
- **Personal:** `personal` → `wasima-akhter/mesut_app`

### **1. Add your personal repository**

```
git remote add personal https://github.com/wasima-akhter/mesut_app.git
```

### **2. Verify both remotes**

```
git remote -v
```

Expected output:

```
origin    https://github.com/sparktechagency/mesut_gundogdu_app.git (fetch)
origin    https://github.com/sparktechagency/mesut_gundogdu_app.git (push)

personal  https://github.com/wasima-akhter/mesut_app.git (fetch)
personal  https://github.com/wasima-akhter/mesut_app.git (push)
```

### **3. Push to either repository**

**Push to company repository**

```
git push origin main
```

**Push to personal repository**

```
git push personal main
```

**Push to both repositories**

```
git push origin main
git push personal main
```

### **4. Set upstream tracking**

If you want your local `main` branch to track your company repository by default:

```
git branch --set-upstream-to=origin/main main
```

Then simply running:

```
git push
```

will push to the company repository.

**My recommendation:** Keep `origin` for company and `personal` for your own GitHub. This makes it easy to maintain both without changing remote URLs repeatedly.
