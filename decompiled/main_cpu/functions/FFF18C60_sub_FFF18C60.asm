; ============================================================================
; Function: sub_FFF18C60
; Address:  0xFFF18C60 - 0xFFF18C80 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB31 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF18C06 (sub_FFF18C06) [Code_Near_Call]
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
; ============================================================================

sub_FFF18C60:
  ; XREF IN: 0xFFF1BB31(Code_Near_Call)
  FFF18C60  6E67              pushm   r6-r7
  FFF18C62  39A4FF            bsr.w   sub_FFF18C06  ; XREF OUT: 0xFFF18C06:sub_FFF18C06
  FFF18C65  FB7280B90000      mov.l   #byte_B980, r7  ; XREF OUT: 0x0000B980:byte_B980
  FFF18C6B  FB62ABD50000      mov.l   #byte_D5AB, r6  ; XREF OUT: 0x0000D5AB:byte_D5AB
loc_FFF18C71:
  ; XREF IN: 0xFFF18C77(Code_Near_Jump), 0xFFF18C7B(Code_Near_Jump)
  FFF18C71  058ABA00          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF18C75  F474              btst    #4, [r7].b
  FFF18C77  21FA              bne.b   loc_FFF18C71  ; XREF OUT: 0xFFF18C71:loc_FFF18C71
  FFF18C79  F460              btst    #0, [r6].b
  FFF18C7B  21F6              bne.b   loc_FFF18C71  ; XREF OUT: 0xFFF18C71:loc_FFF18C71
  FFF18C7D  3F6702            rtsd    #8, r6-r7
