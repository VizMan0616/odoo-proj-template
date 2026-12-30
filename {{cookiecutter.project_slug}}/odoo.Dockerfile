FROM odoo:{{ cookiecutter.odoo_version }}

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    {%- if cookiecutter.odoo_version in ['18.0', '19.0', '20.0'] %}
    && pip3 install ruff --break-system-packages \
    {%- else %}
    && pip3 install ruff \
    {%- endif %}
    {%- if cookiecutter.zed != 'n' %}
    && mkdir -p /mnt/.zed \
    && ln -sfn /etc/odoo/zed-settings.json /mnt/.zed/settings.json \
    {%- endif %}
    {%- if cookiecutter.dev != 'n' or cookiecutter.zed != 'n' %}
    && mkdir -p /opt/odoo-ls-src/addons \
    && ln -sfn /usr/lib/python3/dist-packages/odoo /opt/odoo-ls-src/odoo \
    && ln -sfn /usr/bin/odoo /opt/odoo-ls-src/odoo-bin \
    && ln -sfn /etc/odoo/odools.toml /mnt/odools.toml \
    {%- endif %}
    && rm -rf /var/lib/apt/lists/*

USER odoo
