# The release workflow stages the CA bundle and the binaries in bin/.
FROM scratch
ARG TARGETPLATFORM
COPY bin/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY bin/${TARGETPLATFORM}/newt /newt
ENTRYPOINT ["/newt"]
