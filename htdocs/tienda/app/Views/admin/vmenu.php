<nav class="navbar navbar-expand-lg bg-body-tertiary">
  <div class="container-fluid">
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="<?php echo site_url().'/productos'  ?>">Productos</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="<?php echo site_url().'/categorias'  ?>">Categorías</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="<?php echo site_url().'/clientes'  ?>">Clientes</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="<?php echo site_url().'/admin'  ?>">Gestión productos</a>
        </li>
        <li class="nav-item">
          <a class="nav-link disabled" aria-disabled="true">En construcción</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
