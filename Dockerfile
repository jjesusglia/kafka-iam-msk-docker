FROM quay.io/strimzi/kafka:0.39.0-kafka-3.6.1

USER root:root

# Download and verify AWS MSK IAM Auth JAR
# Version 2.3.5 SHA-256: 3f8f597bad98c5bd5618450a2b5b2d4917734be64671837cb9bda9a0e016fb3d
ENV IAM_AUTH_VERSION=2.3.5
ENV IAM_AUTH_JAR=aws-msk-iam-auth-${IAM_AUTH_VERSION}.jar
ENV IAM_AUTH_URL=https://repo1.maven.org/maven2/software/amazon/msk/aws-msk-iam-auth/${IAM_AUTH_VERSION}/${IAM_AUTH_JAR}
ENV IAM_AUTH_SHA256=3f8f597bad98c5bd5618450a2b5b2d4917734be64671837cb9bda9a0e016fb3d

RUN curl -Lo /opt/kafka/libs/${IAM_AUTH_JAR} ${IAM_AUTH_URL} && \
  echo "${IAM_AUTH_SHA256}  /opt/kafka/libs/${IAM_AUTH_JAR}" | sha256sum -c -

USER 1001
