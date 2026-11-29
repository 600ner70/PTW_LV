
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_GEOCODE_PKG" AS

    --------------------------------------------------------------------------
    -- Returns a human-readable place name for a lat/long via reverse
    -- geocoding (OpenStreetMap Nominatim), checking PTW_GEOCODE_CACHE first.
    --
    -- Never raises - returns NULL on any failure (bad coordinates, network
    -- issue, rate limit, malformed response) so a geocoding problem never
    -- blocks a page that's showing a map for another reason entirely.
    --------------------------------------------------------------------------
    FUNCTION get_place_name(
        p_latitude  IN NUMBER,
        p_longitude IN NUMBER
    ) RETURN VARCHAR2;

END ptw_geocode_pkg;
/
