# Uni Ulm Manual - Step by step guide on how to setup OpenConnect Android App to work seemlessly with vpn.uni-ulm.de

## Minimal setup

1. Add a new vpn connection: "vpn.uni-ulm.de"
2. Edit the vpn connection and set the User-Agent under Advanced: (this is required because without this User-Agent, the vpn server uses legacy responses that dont work with this app)
    - enable "Override reported User-Agent"
    - set the "Reported User-Agent" to exactly "AnyConnect-compatible OpenConnect VPN Agent"

After this, you can login to the vpn without any issues, but you have to manually enter username, password and a up-to-date TOTP code.

If you, like me, dont enjoy doing this every time you want to enable the vpn, you can configure the app to save username and password,
as well as auto-generating the up-to-date TOTP code.

## Steps to completly automate the vpn connection authentication with no user input needed after first input:

This is optional but in my opinion recommended as long as you trust this app with your username, password and TOTP private secret.

1. Under Advanced, set "Batch mode" to "Prompt for empty fields only" (this will then autofill the username and password once you entered them once)
1. Under Authentication set "Software token" to the "TOTP" option
3. "Token string" should set to "base32:YOUR_ACTUAL_PRIVATE_TOTP_SECRET" where you replace YOUR_ACTUAL_PRIVATE_TOTP_SECRET with your private totp secret for uni-ulm (KIZ 2FA).
