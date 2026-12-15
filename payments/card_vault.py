"""Card vault: encrypts card numbers for the partner processor with their RSA public key."""
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding, rsa


def new_vault_key():
    return rsa.generate_private_key(public_exponent=65537, key_size=2048)


def seal_card(partner_public_key, pan: str) -> bytes:
    return partner_public_key.encrypt(
        pan.encode(),
        padding.OAEP(mgf=padding.MGF1(algorithm=hashes.SHA256()), algorithm=hashes.SHA256(), label=None),
    )
