
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_PERMIT_LINK_PKG" AS

    -- How many permits this permit is linked to (either direction).
    -- Used by the dashboard action button - only show the Link icon's
    -- count badge, or decide whether to show the icon at all, without a
    -- caller needing to know about PTW_PERMIT_LINKS_V.
    FUNCTION get_link_count(p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE) RETURN NUMBER;

    -- Creates a link between two permits. Validates:
    --   - both permits exist and resolve to the SAME company_id (VPD
    --     scopes what you can SEE, this is what stops you INSERTing a
    --     link to a permit_id you typed in from another company)
    --   - not linking a permit to itself
    --   - not already linked, in either direction (UQ_PTW_PERMIT_LINKS_PAIR
    --     only catches one direction - this checks both before inserting)
    PROCEDURE add_link(
        p_permit_id        IN  ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_linked_permit_id IN  ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_link_note        IN  ptw_pro.ptw_permit_links.link_note%TYPE DEFAULT NULL,
        p_added            OUT BOOLEAN,
        p_message          OUT VARCHAR2
    );

    -- Removes a link by its link_id. VPD already stops a cross-company
    -- delete from matching any row; this just reports success/failure
    -- cleanly rather than a silent "0 rows deleted".
    PROCEDURE remove_link(
        p_link_id  IN  ptw_pro.ptw_permit_links.link_id%TYPE,
        p_removed  OUT BOOLEAN,
        p_message  OUT VARCHAR2
    );

END ptw_permit_link_pkg;
/
