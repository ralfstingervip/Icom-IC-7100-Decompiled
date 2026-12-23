; ============================================================================
; Function: sub_8066A9C
; Address:  0x08066A9C - 0x08066AB6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08067160 (App_TIM2_IRQHandler) [Code_Near_Call]
; Callees (3):
;   -> 0x080023A8 (sub_80023A8) [Code_Near_Call]
;   -> 0x08066A70 (sub_8066A70) [Code_Near_Call]
;   -> 0x08032DC8 (sub_8032DC8) [Code_Near_Jump]
; ============================================================================

sub_8066A9C:
  ; XREF IN: 0x08067160(Code_Near_Call), 0x0806716C(Data_Offset)
  08066A9C  80B5              PUSH    {R7,LR}
  08066A9E  0121              MOVS    R1, #1
  08066AA0  4FF08040          MOV.W   R0, #0x40000000
  08066AA4  9BF780FC          BL      sub_80023A8  ; XREF OUT: 0x080023A8:sub_80023A8
  08066AA8  FFF7E2FF          BL      sub_8066A70  ; XREF OUT: 0x08066A70:sub_8066A70
  08066AAC  0120              MOVS    R0, #1
  08066AAE  BDE80240          POP.W   {R1,LR}
  08066AB2  CCF789B9          B.W     sub_8032DC8  ; XREF OUT: 0x08032DC8:sub_8032DC8
