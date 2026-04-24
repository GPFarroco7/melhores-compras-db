SET SERVEROUTPUT ON

DECLARE
    CURSOR C_SAC IS
        SELECT  
        S.NR_SAC,
        S.DT_ABERTURA_SAC,
        S.HR_ABERTURA_SAC,
        S.TP_SAC,
        P.CD_PRODUTO,
        P.DS_PRODUTO,
        P.VL_UNITARIO,
        P.VL_PERC_LUCRO,
        C.NR_CLIENTE,
        C.NM_CLIENTE,
        E.SG_ESTADO,
        E.NM_ESTADO
FROM    MC_SGV_SAC S 
INNER JOIN MC_PRODUTO P ON S.CD_PRODUTO = P.CD_PRODUTO
INNER JOIN MC_CLIENTE C ON S.NR_CLIENTE = C.NR_CLIENTE
INNER JOIN MC_END_CLI EC ON C.NR_CLIENTE = EC.NR_CLIENTE
INNER JOIN MC_LOGRADOURO L ON EC.CD_LOGRADOURO_CLI = L.CD_LOGRADOURO
INNER JOIN MC_BAIRRO B ON L.CD_BAIRRO = B.CD_BAIRRO
INNER JOIN MC_CIDADE CID ON B.CD_CIDADE = CID.CD_CIDADE
INNER JOIN MC_ESTADO E ON CID.SG_ESTADO = E.SG_ESTADO;

--Declarando as variáveis usando o %type ensinado no cap 7
V_NR_SAC            MC_SGV_SAC.NR_SAC%TYPE;
V_DT_ABERTURA_SAC   MC_SGV_SAC.DT_ABERTURA_SAC%TYPE;
V_HR_ABERTURA_SAC   MC_SGV_SAC.HR_ABERTURA_SAC%TYPE;
V_TP_SAC            MC_SGV_SAC.TP_SAC%TYPE;
V_CD_PRODUTO        MC_PRODUTO.CD_PRODUTO%TYPE;
V_DS_PRODUTO        MC_PRODUTO.DS_PRODUTO%TYPE;
V_VL_UNITARIO       MC_PRODUTO.VL_UNITARIO%TYPE;
V_VL_PERC_LUCRO     MC_PRODUTO.VL_PERC_LUCRO%TYPE;
V_NR_CLIENTE        MC_CLIENTE.NR_CLIENTE%TYPE;
V_NM_CLIENTE        MC_CLIENTE.NM_CLIENTE%TYPE;
V_SG_ESTADO         MC_ESTADO.SG_ESTADO%TYPE;
V_NM_ESTADO         MC_ESTADO.NM_ESTADO%TYPE;

--Declarando as variáveis auxiliares
V_DS_CLASSIFICACAO_SAC VARCHAR2(30);
V_VL_UNITARIO_LUCRO NUMBER (10,2);

BEGIN
    OPEN C_SAC;
    LOOP
        FETCH C_SAC INTO
        v_nr_sac, v_dt_abertura_sac, v_hr_abertura_sac, v_tp_sac,
        v_cd_produto, v_ds_produto, v_vl_unitario, v_vl_perc_lucro,
        v_nr_cliente, v_nm_cliente, v_sg_estado, v_nm_estado;
        
        EXIT WHEN C_SAC%NOTFOUND;

--Classificações do TP_SAC
    CASE V_TP_SAC
        WHEN 'S' THEN V_DS_CLASSIFICACAO_SAC := 'SUGESTÃO';
        WHEN 'D' THEN V_DS_CLASSIFICACAO_SAC := 'DÚVIDA';
        WHEN 'E' THEN V_DS_CLASSIFICACAO_SAC := 'ELOGIO';
        ELSE V_DS_CLASSIFICACAO_SAC := 'CLASSIFIÇÃO INVÁLIDA';
    END CASE;

--Cálculo do lucro unitário segundo o tópico B do projeto
    V_VL_UNITARIO_LUCRO := (V_VL_PERC_LUCRO / 100) * V_VL_UNITARIO;

--Inserindo agora os dados transformados
    INSERT INTO mc_sgv_ocorrencia_sac (
      nr_ocorrencia_sac,
      dt_abertura_sac,
      hr_abertura_sac,
      ds_tipo_classificacao_sac,
      cd_produto,
      ds_produto,
      vl_unitario_produto,
      vl_perc_lucro,
      vl_unitario_lucro_produto,
      vl_icms_produto,
      nr_cliente,
      nm_cliente,
      sg_estado,
      nm_estado
    )
    VALUES (
    v_nr_sac,
    v_dt_abertura_sac,
    v_hr_abertura_sac,
    v_ds_classificacao_sac,
    v_cd_produto,
    v_ds_produto,
    v_vl_unitario,
    v_vl_perc_lucro,
    v_vl_unitario_lucro,
    NULL, -- pois segundo as instruções o vl_icms_produto deve ficar vazio
    v_nr_cliente,
    v_nm_cliente,
    v_sg_estado,
    v_nm_estado
    );

    END LOOP;

  CLOSE c_sac;
  COMMIT;

  DBMS_OUTPUT.PUT_LINE('Bloco executado. Os dados foram carregados em MC_SGV_OCORRENCIA_SAC.');
END;
/     
