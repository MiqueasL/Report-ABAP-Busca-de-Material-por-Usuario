REPORT ZBUSCAMARA

PARAMETERS: p_user type mara-ernam.

data: lt_mat type mara-matnr.

CALL FUNCTION 'Z_BUSCA_MAT_01'
  EXPORTING
    iv_usuario           = p_user
 IMPORTING
   EV_MATERIAL          = lt_mat
 EXCEPTIONS
   NAO_ENCONTRADO       = 1
   OTHERS               = 2
          .
IF sy-subrc = 0.

WRITE: lt_mat.

ENDIF.
