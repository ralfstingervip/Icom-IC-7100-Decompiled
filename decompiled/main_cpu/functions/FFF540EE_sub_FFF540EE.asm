; ============================================================================
; Function: sub_FFF540EE
; Address:  0xFFF540EE - 0xFFF54111 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371FC (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF53EAF (sub_FFF53EAF) [Code_Near_Jump]
; ============================================================================

sub_FFF540EE:
  ; XREF IN: 0xFFF371FC(Code_Near_Call)
  FFF540EE  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF540F4  B94D              movu.w  0Ah[r4], r5
  FFF540F6  755588            cmp     #-78h, r5
  FFF540F9  12                beq.s   loc_FFF54103  ; XREF OUT: 0xFFF54103:loc_FFF54103
  FFF540FA  755599            cmp     #-67h, r5
  FFF540FD  16                beq.s   loc_FFF54103  ; XREF OUT: 0xFFF54103:loc_FFF54103
  FFF540FE  7555A7            cmp     #-59h, r5
  FFF54101  210F              bne.b   loc_FFF54110  ; XREF OUT: 0xFFF54110:loc_FFF54110
loc_FFF54103:
  ; XREF IN: 0xFFF540F9(Code_Near_Jump), 0xFFF540FD(Code_Near_Jump)
  FFF54103  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF54109  5C41              movu.w  [r4], r1
  FFF5410B  6431              and     #3, r1
  FFF5410D  38A2FD            bra.w   sub_FFF53EAF  ; XREF OUT: 0xFFF53EAF:sub_FFF53EAF
loc_FFF54110:
  ; XREF IN: 0xFFF54101(Code_Near_Jump)
  FFF54110  02                rts
