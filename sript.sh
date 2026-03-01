#!/bin/bash
# 1. Update and install Apache
apt-get update
apt-get install -y apache2

# 2. Get Metadata (The "GCP Magic")
# We query the internal metadata server to get the specific VM name and zone
NAME=$(curl -H "Metadata-Flavor: Google" http://metadata.google.internal/computeMetadata/v1/instance/name)
ZONE=$(curl -H "Metadata-Flavor: Google" http://metadata.google.internal/computeMetadata/v1/instance/zone | cut -d/ -f4)

# 3. Create a polished Welcome Page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to the Cloud</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding-top: 50px; background-color: #f4f4f4; }
        .card { background: white; padding: 20px; border-radius: 10px; display: inline-block; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h1 { color: #4285F4; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Welcome to your Auto-Scaled VM!</h1>
        <p>This instance was provisioned automatically by your <b>GCP Managed Instance Group</b>.</p>
        <hr>
        <p><b>Instance Name:</b> $NAME</p>
        <p><b>Deployment Zone:</b> $ZONE</p>
    </div>
</body>
</html>
EOF

# 4. Ensure Apache is running
systemctl restart apache2
