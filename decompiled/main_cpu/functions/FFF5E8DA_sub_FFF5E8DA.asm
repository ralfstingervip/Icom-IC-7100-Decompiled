; ============================================================================
; Function: sub_FFF5E8DA
; Address:  0xFFF5E8DA - 0xFFF5E8ED (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF69800 (sub_FFF697B6) [Code_Near_Call]
; ============================================================================

sub_FFF5E8DA:
  ; XREF IN: 0xFFF69800(Code_Near_Call)
  FFF5E8DA  6644              mov.l   #4, r4
  FFF5E8DC  FB523A150100      mov.l   #byte_1153A, r5  ; XREF OUT: 0x0001153A:byte_1153A
loc_FFF5E8E2:
  ; XREF IN: 0xFFF5E8EA(Code_Near_Jump)
  FFF5E8E2  F85400            mov.b   #0, [r5]
  FFF5E8E5  71551E            add     #1Eh, r5, r5
  FFF5E8E8  6014              sub     #1, r4
  FFF5E8EA  21F8              bne.b   loc_FFF5E8E2  ; XREF OUT: 0xFFF5E8E2:loc_FFF5E8E2
  FFF5E8EC  02                rts
