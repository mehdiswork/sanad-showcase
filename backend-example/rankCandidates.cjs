// Ranking for candidates already eligible for the order.
function rankCandidates(providers, orderDistrict) {
    return providers.slice().sort((a, b) => {
        // District/Area match
        const aDistrictMatch = (a.coveredAreas || []).some(area => orderDistrict.includes(area)) || a.district === orderDistrict ? 1 : 0;
        const bDistrictMatch = (b.coveredAreas || []).some(area => orderDistrict.includes(area)) || b.district === orderDistrict ? 1 : 0;
        if (bDistrictMatch !== aDistrictMatch) return bDistrictMatch - aDistrictMatch;

        // Rating (higher first)
        if ((b.rating || 0) !== (a.rating || 0)) return (b.rating || 0) - (a.rating || 0);

        // Active requests (fewer first)
        return (a.activeRequests || 0) - (b.activeRequests || 0);
    });
}

module.exports = { rankCandidates };
