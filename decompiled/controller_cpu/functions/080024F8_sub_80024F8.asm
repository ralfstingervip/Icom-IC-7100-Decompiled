; ============================================================================
; Function: sub_80024F8
; Address:  0x080024F8 - 0x08002508 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x080024F0 (sub_80024E6) [Code_Near_Call]
; ============================================================================

sub_80024F8:
  ; XREF IN: 0x080024F0(Code_Near_Call)
  080024F8  80B5              PUSH    {R7,LR}
  080024FA  C046              NOP
  080024FC  C046              NOP
  080024FE  024A              LDR     R2, =0x20026  ; XREF OUT: 0x08002508:dword_8002508
loc_8002500:
  ; XREF IN: 0x08002506(Code_Near_Jump)
  08002500  1100              MOVS    R1, R2
  08002502  1820              MOVS    R0, #0x18
  08002504  ABBE              BKPT    0xAB
  08002506  FBE7              B       loc_8002500  ; XREF OUT: 0x08002500:loc_8002500
