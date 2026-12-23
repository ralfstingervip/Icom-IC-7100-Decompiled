; ============================================================================
; Function: sub_FFF3E53F
; Address:  0xFFF3E53F - 0xFFF3E55A (size=27 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2391C (sub_FFF23913) [Code_Near_Call]
;   <- 0xFFF3E42E (sub_FFF3E411) [Code_Near_Call]
;   <- 0xFFF3E64A (sub_FFF3E55A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3E674 (sub_FFF3E674) [Code_Near_Jump]
; ============================================================================

sub_FFF3E53F:
  ; XREF IN: 0xFFF2391C(Code_Near_Call), 0xFFF3E42E(Code_Near_Call), 0xFFF3E64A(Code_Near_Call)
  FFF3E53F  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E545  F55712            btst    #7, 12h[r5].b
  FFF3E548  2011              beq.b   loc_FFF3E559  ; XREF OUT: 0xFFF3E559:loc_FFF3E559
  FFF3E54A  F15F12            bclr    #7, 12h[r5].b
  FFF3E54D  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E553  F15618            bset    #6, 18h[r5].b
  FFF3E556  381E01            bra.w   sub_FFF3E674  ; XREF OUT: 0xFFF3E674:sub_FFF3E674
loc_FFF3E559:
  ; XREF IN: 0xFFF3E548(Code_Near_Jump)
  FFF3E559  02                rts
