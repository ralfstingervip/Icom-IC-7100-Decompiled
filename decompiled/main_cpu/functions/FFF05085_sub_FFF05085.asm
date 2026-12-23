; ============================================================================
; Function: sub_FFF05085
; Address:  0xFFF05085 - 0xFFF050B5 (size=48 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF05152 (sub_FFF050B5) [Code_Near_Call]
;   <- 0xFFF05159 (sub_FFF050B5) [Code_Near_Call]
;   <- 0xFFF053B6 (sub_FFF0539C) [Code_Near_Call]
;   <- 0xFFF09F71 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EF89 (sub_FFF1EF3F) [Code_Near_Call]
;   <- 0xFFF1EFAA (sub_FFF1EFA8) [Code_Near_Call]
;   <- 0xFFF4262D (sub_FFF42629) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04CD1 (sub_FFF04CD1) [Code_Near_Call]
; ============================================================================

sub_FFF05085:
  ; XREF IN: 0xFFF05152(Code_Near_Call), 0xFFF05159(Code_Near_Call), 0xFFF053B6(Code_Near_Call), 0xFFF09F71(Code_Near_Call), 0xFFF1EF89(Code_Near_Call), 0xFFF1EFAA(Code_Near_Call), 0xFFF4262D(Code_Near_Call)
  FFF05085  7EA6              push.l  r6
  FFF05087  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF0508D  C341              mov.b   r1, [r4]
  FFF0508F  5B16              movu.b  r1, r6
  FFF05091  0540FCFF          bsr.a   sub_FFF04CD1  ; XREF OUT: 0xFFF04CD1:sub_FFF04CD1
  FFF05095  6106              cmp     #0, r6
  FFF05097  2013              beq.b   loc_FFF050AA  ; XREF OUT: 0xFFF050AA:loc_FFF050AA
  FFF05099  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF0509F  F050              bset    #0, [r5].b
  FFF050A1  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF050A7  3C5B00            mov.b   #0, 0Bh[r5]
loc_FFF050AA:
  ; XREF IN: 0xFFF05097(Code_Near_Jump)
  FFF050AA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF050B0  F055              bset    #5, [r5].b
  FFF050B2  3F6601            rtsd    #4, r6-r6
