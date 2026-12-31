import { OAuth2Client } from 'google-auth-library';

const googleClient = new OAuth2Client();

export class GoogleVerificationError extends Error {
  constructor(status, message, code) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

export async function verifyGoogleIdToken(idToken, {
  clientId = process.env.GOOGLE_SERVER_CLIENT_ID,
  client = googleClient,
} = {}) {
  if (!clientId || !/^[a-zA-Z0-9-]+\.apps\.googleusercontent\.com$/.test(clientId)) {
    throw new GoogleVerificationError(503, 'Google ile giriş henüz yapılandırılmadı.', 'GOOGLE_NOT_CONFIGURED');
  }
  try {
    // Google's maintained library verifies signature, audience, issuer and expiry.
    const ticket = await client.verifyIdToken({ idToken, audience: clientId });
    return ticket.getPayload();
  } catch (error) {
    if (['ENOTFOUND', 'EAI_AGAIN', 'ETIMEDOUT', 'ECONNRESET'].includes(error.code)) {
      throw new GoogleVerificationError(503, 'Google doğrulama hizmetine ulaşılamadı. Tekrar dene.', 'GOOGLE_UNAVAILABLE');
    }
    // Never return token contents or verification-library diagnostics to clients.
    throw new GoogleVerificationError(401, 'Google oturumu doğrulanamadı. Tekrar giriş yap.', 'GOOGLE_TOKEN_INVALID');
  }
}
