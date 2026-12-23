; ============================================================================
; Function: sub_FFF3C620
; Address:  0xFFF3C620 - 0xFFF3C64A (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF3C620:
  ; XREF IN: 0xFFF864DC(Data_Offset)
  FFF3C620  7EA6              push.l  r6
  FFF3C622  FB42EDC30000      mov.l   #byte_C3ED, r4  ; XREF OUT: 0x0000C3ED:byte_C3ED
  FFF3C628  5845              movu.b  [r4], r5
  FFF3C62A  EF16              mov.l   r1, r6
  FFF3C62C  6601              mov.l   #0, r1
  FFF3C62E  6115              cmp     #1, r5
  FFF3C630  17                beq.s   loc_FFF3C637  ; XREF OUT: 0xFFF3C637:loc_FFF3C637
  FFF3C631  B04D              movu.b  1[r4], r5
  FFF3C633  6115              cmp     #1, r5
  FFF3C635  2112              bne.b   loc_FFF3C647  ; XREF OUT: 0xFFF3C647:loc_FFF3C647
loc_FFF3C637:
  ; XREF IN: 0xFFF3C630(Code_Near_Jump)
  FFF3C637  6603              mov.l   #0, r3
  FFF3C639  6612              mov.l   #1, r2
  FFF3C63B  75415B            mov.l   #5Bh, r1 ; '['
  FFF3C63E  057049FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF3C642  6611              mov.l   #1, r1
  FFF3C644  F86402            mov.b   #2, [r6]
loc_FFF3C647:
  ; XREF IN: 0xFFF3C635(Code_Near_Jump)
  FFF3C647  3F6601            rtsd    #4, r6-r6
