{...}: {
  virtualisation.oci-containers.containers = {
    hermes-agent-planetary = {
      image = "docker.io/nousresearch/hermes-agent:latest";
      ports = [
        "8643:8642"
        "9120:9119"
      ];
      volumes = ["/var/data/hermes-planetary:/opt/data"];
      environment = {
        HERMES_UID = "1000";
        HERMES_GID = "1000";
        HERMES_DASHBOARD = "1";
      };
      cmd = ["gateway" "run"];
    };
  };
}
