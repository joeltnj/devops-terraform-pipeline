# ============================================================
# NGINX CONFIG — Généré par Terraform (templatefile)
# Ne pas éditer manuellement — modifie le .tpl à la place
# ============================================================

events {
    worker_connections 1024;
}

http {
    # -- Log format selon l'environnement --
    access_log /var/log/nginx/access.log;
    error_log  /var/log/nginx/error.log;

    server {
        # Port d'écoute interne du proxy (toujours 80 en interne)
        listen 80;

        # Nom du serveur = nom de l'environnement
        server_name ${environment}.tuzostack.local;

        # -- Route principale : redirige vers l'app --
        location / {
            # app_alias = "app" → résolu par DNS Docker interne
            # Analogie : le réceptionniste envoie au bureau "app"
            proxy_pass http://${app_alias}:80;

            # Headers pour que l'app sache d'où vient la requête
            proxy_set_header Host              $host;
            proxy_set_header X-Real-IP         $remote_addr;
            proxy_set_header X-Forwarded-For   $proxy_add_x_forwarded_for;
            proxy_set_header X-Environment     "${environment}";
        }

        # -- Health check endpoint --
        location /health {
            access_log off;  # pas de log pour les health checks
            return 200 "tuzostack-${environment} OK\n";
            add_header Content-Type text/plain;
        }
    }
}