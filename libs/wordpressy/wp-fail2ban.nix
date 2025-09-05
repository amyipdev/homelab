{ config, lib, pkgs, ... }:

{
  services.fail2ban = {
    jails = {
      wordpress-hard.settings = {
        enabled = true;
        filter = "wordpress-hard";
        logpath = "/var/log/auth.log";
        maxretry = 1;
        port = "http,https";
      }; 
      wordpress-soft.settings = {
        enabled = true;
        filter = "wordpress-soft";
        logpath = "/var/log/auth.log";
        maxretry = 3;
        port = "http,https";
      };
    };
  };
  environment.etc = {
    "fail2ban/filter.d/wordpress-hard.conf".text = lib.mkDefault (lib.mkAfter ''
      [INCLUDES]
      before = common.conf

      [Definition]
      _daemon = (?:wordpress|wp)
      failregex = ^%(__prefix_line)sBlocked authentication attempt for .* from <HOST>$
                  ^%(__prefix_line)sBlocked user enumeration attempt from <HOST>$
                  ^%(__prefix_line)sSpam comment \d+ from <HOST>$
                  ^%(__prefix_line)sXML-RPC multicall authentication failure from <HOST>$
                  ^%(__prefix_line)sPingback error .* generated from <HOST>$
                  ^%(__prefix_line)sAuthentication attempt for unknown user .* from <HOST>$
                  ^%(__prefix_line)sXML-RPC authentication attempt for unknown user .* from <HOST>$
      ignoreregex =
    '');
    "fail2ban/filter.d/wordpress-soft.conf".text = lib.mkDefault (lib.mkAfter ''
      [INCLUDES]
      before = common.conf

      [Definition]
      _daemon = (?:wordpress|wp)
      failregex = ^%(__prefix_line)sAuthentication failure for .* from <HOST>$
                  ^%(__prefix_line)sXML-RPC authentication failure for .* from <HOST>$
      ignoreregex =
    '');
  };
}
