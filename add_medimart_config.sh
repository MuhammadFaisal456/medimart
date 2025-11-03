#!/bin/bash

CONFIG_DIR=".idea/runConfigurations"
mkdir -p $CONFIG_DIR

cat <<EOL > $CONFIG_DIR/run_medimart.xml
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="Run Medimart" type="FlutterRunConfigurationType" factoryName="Flutter" temporary="false">
    <option name="mainPath" value="\$PROJECT_DIR\$/lib/main.dart" />
    <option name="additionalArgs" value="" />
    <option name="flutterMode" value="DEBUG" />
    <option name="targetDeviceId" value="" />
    <option name="buildFlavor" value="" />
    <option name="workingDirectory" value="\$PROJECT_DIR\$" />
  </configuration>
</component>
EOL

echo "Flutter Run configuration for Medimart added!"

chmod +x add_medimart_config.sh


./add_medimart_config.sh



