; ============================================================================
; Function: sub_FFF44E47
; Address:  0xFFF44E47 - 0xFFF44E80 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EA11 (sub_FFF4E93D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45FF2 (sub_FFF45FF2) [Code_Near_Call]
;   -> 0xFFF46395 (sub_FFF46395) [Code_Near_Call]
; ============================================================================

sub_FFF44E47:
  ; XREF IN: 0xFFF4EA11(Code_Near_Call)
  FFF44E47  7EA6              push.l  r6
  FFF44E49  FB5265DC0000      mov.l   #byte_DC65, r5  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44E4F  F450              btst    #0, [r5].b
  FFF44E51  FCDB42            scgeu.l r4
  FFF44E54  5B16              movu.b  r1, r6
  FFF44E56  4764              cmp     r6, r4
  FFF44E58  2025              beq.b   loc_FFF44E7D  ; XREF OUT: 0xFFF44E7D:loc_FFF44E7D
  FFF44E5A  7C06              btst    #0, r6
  FFF44E5C  FCE052            bmgeu   #0, [r5].b
  FFF44E5F  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44E65  F056              bset    #6, [r5].b
  FFF44E67  398B11            bsr.w   sub_FFF45FF2  ; XREF OUT: 0xFFF45FF2:sub_FFF45FF2
  FFF44E6A  6106              cmp     #0, r6
  FFF44E6C  10                beq.s   loc_FFF44E74  ; XREF OUT: 0xFFF44E74:loc_FFF44E74
  FFF44E6D  05281500          bsr.a   sub_FFF46395  ; XREF OUT: 0xFFF46395:sub_FFF46395
  FFF44E71  3F6601            rtsd    #4, r6-r6
loc_FFF44E74:
  ; XREF IN: 0xFFF44E6C(Code_Near_Jump)
  FFF44E74  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF44E7A  3CD100            mov.b   #0, 11h[r5]
loc_FFF44E7D:
  ; XREF IN: 0xFFF44E58(Code_Near_Jump)
  FFF44E7D  3F6601            rtsd    #4, r6-r6
