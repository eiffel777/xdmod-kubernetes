UPDATE
    ${DESTINATION_SCHEMA}.podfact AS f
JOIN
    ${DESTINATION_SCHEMA}.k8s_user AS u ON u.id = f.k8s_user_id
JOIN
    ${UTILITY_SCHEMA}.systemaccount AS sa
        ON sa.username = u.username AND sa.resource_id = f.resource_id
SET
    f.person_id = sa.person_id
WHERE
    f.person_id = -1
AND
    f.last_modified >= ${LAST_MODIFIED}
//
