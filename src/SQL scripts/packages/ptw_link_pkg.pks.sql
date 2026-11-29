
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_LINK_PKG" AS
    -- Links permits, ATWs and DRAs to each other (table PTW_DOC_LINKS).
    -- Two items can be linked when they are: different kinds, the same company,
    -- the same site, not closed/cancelled/revoked, still in date (today or later),
    -- and their dates overlap (ATW valid date = DRA assessment date, and that day
    -- falls within the permit's start to end; an unstarted permit = today onwards).
    -- A DRA must be completed, and say work can proceed, to be linked to a permit.
    -- Links on closed or out-of-date items can't be removed; removals are recorded.

    c_permit CONSTANT VARCHAR2(6) := 'PERMIT';
    c_atw    CONSTANT VARCHAR2(6) := 'ATW';
    c_dra    CONSTANT VARCHAR2(6) := 'DRA';

    -- NULL when the two items can be linked, otherwise the reason they can't.
    FUNCTION link_problem (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2;

    -- 'Y' / 'N' versions for SQL (LOVs, conditions).
    FUNCTION can_link (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION is_linked (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2;

    -- Raises ORA-20301 with the reason when the link isn't allowed.
    PROCEDURE add_link (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    );

    -- NULL when the link can be removed from this item, otherwise why not.
    FUNCTION removal_problem (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION can_remove (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    ) RETURN VARCHAR2;

    -- Marks the link removed (who + when). The row is kept as a record.
    -- Raises ORA-20302 with the reason when it can't be removed.
    PROCEDURE remove_link (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    );

    -- Number of items linked to this one (includes the Person in Charge ATW).
    FUNCTION link_count (p_type IN VARCHAR2, p_id IN NUMBER) RETURN NUMBER;

    -- Site and a one-line title for page 53. Raises ORA-20303 if not found.
    PROCEDURE get_item_header (
        p_type    IN  VARCHAR2,
        p_id      IN  NUMBER,
        p_site_id OUT NUMBER,
        p_title   OUT VARCHAR2
    );

    -- Paperclip button that opens page 53. NULL for users without 'Can Issue ATW'.
    FUNCTION links_button (p_type IN VARCHAR2, p_id IN NUMBER) RETURN VARCHAR2;

END ptw_link_pkg;
/
