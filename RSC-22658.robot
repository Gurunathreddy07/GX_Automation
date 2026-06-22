*** Settings ***
Resource          ../Resources/Common_Resource.robot
Library           String

*** Variables ***
${TRIGGER}                CCA-Initial
${SESSION_PREFIX}         gxsession
${PCC_CASE_INSENSITIVE}   True
${GGSN_ADDR_CAN}          0xcfdbaf60
${GGSN_ADDR_MEX}          0xbe7b2800
${GGSN_ADDR_12}          0x500a0000
${GGSN_ADDR_5870}          0x9a469c00
${GGSN_ADDR_236}          0xc68ecc00
${GGSN_ADDR_6012}          0xd20a0f00
${GGSN_ADDR_531}         0xc80d91e0

*** Test Cases ***
RSC-22665
    ${IMSI}   Set Variable      310590999910409
    ${MSISDN}   Set Variable      190363846409
    ${PCC_RULE}   Set Variable      allow
    ${SESSION_PREFIX}   Set Variable      GX_Aut
    ${TRIGGER}   Set Variable      CCA-Initial

    Generate Unique Session Id    ${SESSION_PREFIX}
    Prepare Initial XML From Template    ${IMSI}    ${MSISDN}    ${GGSN_ADDR_12}
    Trigger CCR Initial
    Sleep    2s
    Fetch RSC PS Gx Trace
    Wait For CCA Initial Line For Session   ${LOCAL_TRACE_FILE}    ${SESSION_ID}   30s   1s
    Print Latest CCA Initial Trace For Session    ${LOCAL_TRACE_FILE}    ${SESSION_ID}   18
