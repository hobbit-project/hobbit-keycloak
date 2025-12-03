FROM quay.io/keycloak/keycloak:26.4

# Copy the new config file to the 'conf' directory
COPY configuration/keycloak.conf /opt/keycloak/conf/keycloak.conf

# Copy themes
COPY themes /opt/keycloak/themes
COPY hobbit /opt/keycloak/themes/hobbit/login/hobbit

# Run the build to lock in the configuration
RUN /opt/keycloak/bin/kc.sh build

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
