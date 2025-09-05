{
  serverName = "titanydsa.org";

  addSSL = true;
  enableACME = true;
  http2 = true;
  http3 = true;
  locations."/" = {
    proxyPass = "http://${builtins.readFile ../.titanydsa.tmp}:8080";
    extraConfig = ''
      proxy_set_header Host $host;
      proxy_set_header X-Real-IP $remote_addr;
      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    '';
  };
}
