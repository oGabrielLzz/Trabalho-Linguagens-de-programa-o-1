FROM eclipse-temurin:21-jdk-jammy@sha256:d8f38a1b0dd10ea48bfdd161614157d29ef6154ca86371446dcd54cadcda8faf
ARG KOTLIN_VERSION=2.4.21
WORKDIR /opt/kotlin
RUN curl -fLsS --retry 3 "https://github.com/JetBrains/kotlin/releases/download/v${KOTLIN_VERSION}/kotlin-compiler-${KOTLIN_VERSION}.zip" -o compiler.zip && jar xf compiler.zip && rm compiler.zip && chmod +x kotlinc/bin/kotlinc
ENV PATH="/opt/kotlin/kotlinc/bin:${PATH}"
RUN kotlinc -version
