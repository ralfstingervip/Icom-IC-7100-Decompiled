; ============================================================================
; Function: sub_FFF3C64A
; Address:  0xFFF3C64A - 0xFFF3C671 (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF3C64A:
  ; XREF IN: 0xFFF868E4(Data_Offset)
  FFF3C64A  7EA6              push.l  r6
  FFF3C64C  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3C652  5A457D01          movu.b  17Dh[r4], r5
  FFF3C656  EF16              mov.l   r1, r6
  FFF3C658  6601              mov.l   #0, r1
  FFF3C65A  6115              cmp     #1, r5
  FFF3C65C  2112              bne.b   loc_FFF3C66E  ; XREF OUT: 0xFFF3C66E:loc_FFF3C66E
  FFF3C65E  6603              mov.l   #0, r3
  FFF3C660  6612              mov.l   #1, r2
  FFF3C662  754148            mov.l   #48h, r1 ; 'H'
  FFF3C665  054949FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF3C669  6611              mov.l   #1, r1
  FFF3C66B  F86402            mov.b   #2, [r6]
loc_FFF3C66E:
  ; XREF IN: 0xFFF3C65C(Code_Near_Jump)
  FFF3C66E  3F6601            rtsd    #4, r6-r6
