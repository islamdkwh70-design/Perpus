<!doctype html>
<html lang="id">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login - SIPERPUS AI</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  </head>
  <body class="bg-light">
    <div class="container py-5">
      <div class="row justify-content-center">
        <div class="col-md-5">
          <div class="card shadow-sm">
            <div class="card-body">
              <h4 class="card-title mb-4">Login SIPERPUS AI</h4>
              <form method="post" action="/login">
                <?php echo \csrf_field(); ?>
                <div class="mb-3">
                  <label class="form-label">Email / Username</label>
                  <input type="text" name="username" class="form-control" required>
                </div>
                <div class="mb-3">
                  <label class="form-label">Password</label>
                  <input type="password" name="password" class="form-control" required>
                </div>
                <div class="d-grid">
                  <button class="btn btn-primary">Login</button>
                </div>
              </form>
            </div>
          </div>
          <p class="text-center text-muted mt-3 small">Demo account: admin / admin123</p>
        </div>
      </div>
    </div>
  </body>
</html>
