; ============================================================================
; Function: sub_FFF38AF6
; Address:  0xFFF38AF6 - 0xFFF38B1C (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF569AA (sub_FFF569AA) [Code_Near_Call]
;   -> 0xFFF569C3 (sub_FFF569C3) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38AF6:
  ; XREF IN: 0xFFF80D3C(Data_Offset)
  FFF38AF6  7EA6              push.l  r6
  FFF38AF8  EF16              mov.l   r1, r6
  FFF38AFA  05B0DE01          bsr.a   sub_FFF569AA  ; XREF OUT: 0xFFF569AA:sub_FFF569AA
  FFF38AFE  6101              cmp     #0, r1
  FFF38B00  16                beq.s   loc_FFF38B06  ; XREF OUT: 0xFFF38B06:loc_FFF38B06
  FFF38B01  F86400            mov.b   #0, [r6]
  FFF38B04  2E13              bra.b   loc_FFF38B17  ; XREF OUT: 0xFFF38B17:loc_FFF38B17
loc_FFF38B06:
  ; XREF IN: 0xFFF38B00(Code_Near_Jump)
  FFF38B06  6601              mov.l   #0, r1
  FFF38B08  05BBDE01          bsr.a   sub_FFF569C3  ; XREF OUT: 0xFFF569C3:sub_FFF569C3
  FFF38B0C  C361              mov.b   r1, [r6]
  FFF38B0E  FB12F08AF3FF      mov.l   #sub_FFF38AF0, r1  ; XREF OUT: 0xFFF38AF0:sub_FFF38AF0
  FFF38B14  3948EA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38B17:
  ; XREF IN: 0xFFF38B04(Code_Near_Jump)
  FFF38B17  6611              mov.l   #1, r1
  FFF38B19  3F6601            rtsd    #4, r6-r6
