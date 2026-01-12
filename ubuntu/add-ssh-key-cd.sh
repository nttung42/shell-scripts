# Generate a new SSH key for GitHub Actions deployment
ssh-keygen -t ed25519 -C "github-actions-deploy" 
# The key will be saved to the default location (~/.ssh/id_ed25519)
# without a passphrase for automated use
eval "$(ssh-agent -s)"

ssh-add ~/.ssh/id_ed25519
cat /root/.ssh/id_ed25519.pub >> /root/.ssh/authorized_keys
chmod 600 /root/.ssh/authorized_keys
echo "SSH key added to authorized_keys for deployment."
cat /root/.ssh/id_ed25519