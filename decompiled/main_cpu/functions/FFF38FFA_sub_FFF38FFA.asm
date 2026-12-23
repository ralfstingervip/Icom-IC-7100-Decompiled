; ============================================================================
; Function: sub_FFF38FFA
; Address:  0xFFF38FFA - 0xFFF39032 (size=56 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF38FFA:
  ; XREF IN: 0xFFF814BC(Data_Offset)
  FFF38FFA  7EA6              push.l  r6
  FFF38FFC  EF16              mov.l   r1, r6
  FFF38FFE  FB128E8FF3FF      mov.l   #sub_FFF38F8E, r1  ; XREF OUT: 0xFFF38F8E:sub_FFF38F8E
  FFF39004  3958E5            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF39007  05DEC902          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF3900B  6101              cmp     #0, r1
  FFF3900D  211D              bne.b   loc_FFF3902A  ; XREF OUT: 0xFFF3902A:loc_FFF3902A
  FFF3900F  F86401            mov.b   #1, [r6]
  FFF39012  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39018  B94D              movu.w  0Ah[r4], r5
  FFF3901A  755536            cmp     #36h, r5 ; '6'
  FFF3901D  2110              bne.b   loc_FFF3902D  ; XREF OUT: 0xFFF3902D:loc_FFF3902D
  FFF3901F  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF39025  B04D              movu.b  1[r4], r5
  FFF39027  6115              cmp     #1, r5
  FFF39029  1C                bne.s   loc_FFF3902D  ; XREF OUT: 0xFFF3902D:loc_FFF3902D
loc_FFF3902A:
  ; XREF IN: 0xFFF3900D(Code_Near_Jump)
  FFF3902A  F86402            mov.b   #2, [r6]
loc_FFF3902D:
  ; XREF IN: 0xFFF3901D(Code_Near_Jump), 0xFFF39029(Code_Near_Jump)
  FFF3902D  6611              mov.l   #1, r1
  FFF3902F  3F6601            rtsd    #4, r6-r6
