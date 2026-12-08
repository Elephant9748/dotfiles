### Generate default letsencrypt dns-01 for duckdns.org

cerbot [more instrction](https://certbot.eff.org/instructions?ws=nginx&os=pip)

```
sudo /opt/certbot/bin/pip install --upgrade pip certbot certbot-nginx

sudo certbot certonly --key-type ecdsa --elliptic-curve secp384r1 \
    --manual --preferred-challenges dns-01 \
    --email bigortm13@tutanota.com --agree-tos -d <mydomain> -v

# or use certname
sudo certbot certonly --key-type ecdsa --elliptic-curve secp384r1 \
    --cert-name <mydomain>
    --manual --preferred-challenges dns-01 \
    --email <myemail> --agree-tos -d <mydomain> -v

# clean up name domain
sudo certbot delete --cert-name <mydomain>-0002
sudo certbot delete --cert-name <mydomain>

# to view all available certbot options
certbot --help all
certbot --help security

```

Adding TXT record to DuckDNS

```
curl "https://www.duckdns.org/update?domains=rpi-brandon&token=<TOKEN-OF-DUCKDNS-USER>&txt=<VALUE-FROM-CERTBOT-TO-TXT-RECORD>&verbose=true"
```

verify TXT record

```
dig +short TXT _acme-challenge.<mydomain>
```

Optional DH Parameters

```
sudo openssl dhparam -out /etc/letsencrypt/ssl-dhparams.pem 4096
or
sudo openssl dhparam -out /etc/letsencrypt/ssl-dhparams.pem 2048
```
