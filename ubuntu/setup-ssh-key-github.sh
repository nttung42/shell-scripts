# Setup SSH Key for GitHub
if [ ! -f ~/.ssh/id_rsa ]; then
    ssh-keygen -t rsa -b 4096 -C "github-setup" -f ~/.ssh/id_rsa -N "" 
fi

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_rsa
echo "Add the following SSH public key to your GitHub account:"
cat ~/.ssh/id_rsa.pub

echo "Press [Enter] after adding the key to GitHub..."
read