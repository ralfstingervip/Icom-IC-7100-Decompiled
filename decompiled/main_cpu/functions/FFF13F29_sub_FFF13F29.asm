; ============================================================================
; Function: sub_FFF13F29
; Address:  0xFFF13F29 - 0xFFF13F48 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C80E (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF13F29:
  ; XREF IN: 0xFFF1C80E(Code_Near_Call)
  FFF13F29  6E67              pushm   r6-r7
  FFF13F2B  754711            mov.l   #11h, r7
  FFF13F2E  FB6237BF0000      mov.l   #byte_BF37, r6  ; XREF OUT: 0x0000BF37:byte_BF37
loc_FFF13F34:
  ; XREF IN: 0xFFF13F43(Code_Near_Jump)
  FFF13F34  EF61              mov.l   r6, r1
  FFF13F36  754318            mov.l   #18h, r3
  FFF13F39  7542FF            mov.l   #-1, r2
  FFF13F3C  7F88              sstr.b
  FFF13F3E  716618            add     #18h, r6, r6
  FFF13F41  6017              sub     #1, r7
  FFF13F43  21F1              bne.b   loc_FFF13F34  ; XREF OUT: 0xFFF13F34:loc_FFF13F34
  FFF13F45  3F6702            rtsd    #8, r6-r7
