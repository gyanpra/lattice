"""Issues the access tokens the mobile app sends to every API."""
import jwt

from payments.settings import SIGNING_KEY


def issue_token(user_id: str) -> str:
    return jwt.encode({"sub": user_id, "scope": "payments"}, SIGNING_KEY, algorithm="RS256")
