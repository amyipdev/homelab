{
  serverName = "default-nginx.amyip.net";
  addSSL = true;
  enableACME = true;
  http2 = true;
  http3 = true;
  default = true;
  locations."/" = {
    return = 403;
  };
}
