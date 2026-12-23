; ============================================================================
; Function: sub_20000042
; Address:  0x20000042 - 0x20000064 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x200001B6 (sub_20000168) [Code_Near_Jump]
; Callees (1):
;   -> 0x20000026 (sub_20000026) [Code_Near_Call]
; ============================================================================

sub_20000042:
  ; XREF IN: 0x200001B6(Code_Near_Jump)
  20000042  80B5              PUSH    {R7,LR}
  20000044  4520              MOVS    R0, #0x45 ; 'E'
  20000046  FFF7EEFF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  2000004A  5220              MOVS    R0, #0x52 ; 'R'
  2000004C  FFF7EBFF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  20000050  5220              MOVS    R0, #0x52 ; 'R'
  20000052  FFF7E8FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  20000056  4F20              MOVS    R0, #0x4F ; 'O'
  20000058  FFF7E5FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  2000005C  5220              MOVS    R0, #0x52 ; 'R'
  2000005E  FFF7E2FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
loc_20000062:
  ; XREF IN: 0x20000062(Code_Near_Jump)
  20000062  FEE7              B       loc_20000062  ; XREF OUT: 0x20000062:loc_20000062
