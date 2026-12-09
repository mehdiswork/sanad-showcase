const assert = require('node:assert/strict');
const { test } = require('node:test');
const { rankCandidates } = require('./rankCandidates.cjs');
const { toCustomerProvider } = require('./providerPublicProfile.cjs');

test('ranks by district, rating, then current workload', () => {
    const providers = [
        { name: 'D', district: 'South', rating: 5, activeRequests: 0 },
        { name: 'A', district: 'North', rating: 4.8, activeRequests: 3 },
        { name: 'B', coveredAreas: ['North'], rating: 4.8, activeRequests: 2 },
        { name: 'C', district: 'North', rating: 4, activeRequests: 0 },
    ];
    assert.deepEqual(rankCandidates(providers, 'North').map((provider) => provider.name), ['B', 'A', 'C', 'D']);
    assert.equal(providers[0].name, 'D');
});

test('projects only public provider information', () => {
    const provider = { providerNickname: '  Sample provider  ', name: 'Legal name', phone: 'Synthetic phone', rating: 4 };
    assert.deepEqual(toCustomerProvider(provider), {
        name: 'Sample provider',
        providerNickname: 'Sample provider',
        rating: 4,
    });
    assert.equal(toCustomerProvider(null), null);
});
