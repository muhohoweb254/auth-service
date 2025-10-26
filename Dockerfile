# Use the base Keycloak image
FROM quay.io/keycloak/keycloak:25.0

# Copy your realm JSON file into the import directory
COPY school-realm.json /opt/keycloak/data/import/


# Copy the entire locum-theme directory into the Keycloak themes directory
COPY ./themes/locum-theme/ /opt/keycloak/themes/locum-theme/

# Copy the SPI JAR into the Keycloak container
COPY keycloak-registration-spi-0.0.1-SNAPSHOT.jar /opt/keycloak/providers/keycloak-registration-spi-0.0.1-SNAPSHOT.jar

RUN /opt/keycloak/bin/kc.sh build

# Use the default ENTRYPOINT from the base image, but add the --import-realm flag
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--import-realm", "--http-relative-path=keycloak/auth"]