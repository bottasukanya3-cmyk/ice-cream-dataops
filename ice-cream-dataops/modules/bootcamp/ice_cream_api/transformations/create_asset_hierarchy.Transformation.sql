SELECT
    external_id AS externalId,
    name AS name,
    description AS description,
    IF(
        parent_external_id = ''
        OR parent_external_id IS NULL,
        NULL,
        node_reference(
            'icapi_dm_space',
            parent_external_id
        )
    ) AS parent
FROM `ice-cream-factory-db`.`assets`