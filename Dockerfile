# fluentd/Dockerfile

FROM fluent/fluentd:edge-debian
USER root

# To connect to docker.elastic.co/elasticsearch/elasticsearch:8.x, it requires elasticsearch v8 gem
# Ref. https://github.com/elastic/elasticsearch-ruby/blob/main/README.md#compatibility
RUN gem install elasticsearch --no-document --version 8.19.0

# Remove any existing fluent-plugin-elasticsearch versions
# First try normal uninstall
RUN gem uninstall fluent-plugin-elasticsearch --all --force --executables 2>&1 || true

# Force removal by finding and removing gem directories manually
RUN find /usr/local/bundle -name "*fluent-plugin-elasticsearch*" -type d -exec rm -rf {} + 2>/dev/null || true && \
    find /usr/local/bundle -name "*fluent-plugin-elasticsearch*" -type f -delete 2>/dev/null || true

# Clear gem cache
RUN gem cleanup fluent-plugin-elasticsearch 2>/dev/null || true

# Install the specific version we need
RUN gem install fluent-plugin-elasticsearch --no-document --version 5.4.3

# Verify the installed version (should show 5.4.3)
RUN gem list fluent-plugin-elasticsearch

# Create buffer directory
RUN mkdir -p /fluentd/buffer && chown -R fluent /fluentd

USER fluent