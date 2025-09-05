{
  serverName = "mail.amyip.net";

  #addSSL = true;
  #enableACME = true;
  #http2 = true;
  #http3 = true;
  locations."/" = {
    proxyPass = "http://${builtins.readFile ../.mail.tmp}:8080";
    extraConfig = ''
      proxy_set_header Host $host;
      proxy_set_header X-Real-IP $remote_addr;
      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    '';
  };
  locations."^~ /.well-known/acme-challenge/" = {
    proxyPass = "http://${builtins.readFile ../.mail.tmp}:80";
    extraConfig = ''
      proxy_set_header Host $host;
      proxy_set_header X-Real-IP $remote_addr;
      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    '';
  };
}
