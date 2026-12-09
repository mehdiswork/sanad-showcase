const DEFAULT_PROVIDER_NICKNAME = 'مزود الخدمة';

function getProviderNickname(provider) {
  const nickname = typeof provider?.providerNickname === 'string'
    ? provider.providerNickname.trim()
    : '';
  return nickname || DEFAULT_PROVIDER_NICKNAME;
}

/**
 * Produces a provider object safe for a customer response. The `name` key is
 * deliberately kept for Flutter compatibility, but always contains the
 * provider's admin-managed nickname — never their legal name.
 */
function toCustomerProvider(provider) {
  if (!provider) return null;
  const data = typeof provider.toObject === 'function' ? provider.toObject() : { ...provider };
  const nickname = getProviderNickname(data);
  return { name: nickname, providerNickname: nickname, rating: data.rating ?? null };
}

module.exports = { DEFAULT_PROVIDER_NICKNAME, getProviderNickname, toCustomerProvider };
