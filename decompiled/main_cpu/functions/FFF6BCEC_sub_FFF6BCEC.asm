; ============================================================================
; Function: sub_FFF6BCEC
; Address:  0xFFF6BCEC - 0xFFF6BD3E (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FC98 (sub_FFF1FC8A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF67817 (sub_FFF67817) [Code_Near_Call]
;   -> 0xFFF6BCCE (sub_FFF6BCCE) [Code_Near_Call]
;   -> 0xFFF660F7 (sub_FFF660F7) [Code_Near_Call]
;   -> 0xFFF66158 (sub_FFF66158) [Code_Near_Call]
; ============================================================================

sub_FFF6BCEC:
  ; XREF IN: 0xFFF1FC98(Code_Near_Call)
  FFF6BCEC  6080              sub     #8, sp
  FFF6BCEE  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF6BCF4  F457              btst    #7, [r5].b
  FFF6BCF6  2046              beq.b   loc_FFF6BD3C  ; XREF OUT: 0xFFF6BD3C:loc_FFF6BD3C
  FFF6BCF8  EF02              mov.l   sp, r2
  FFF6BCFA  710104            add     #8+var_4, sp, r1
  FFF6BCFD  051ABBFF          bsr.a   sub_FFF67817  ; XREF OUT: 0xFFF67817:sub_FFF67817
  FFF6BD01  EC05              mov.l   8+var_8[sp], r5
  FFF6BD03  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6BD09  B03C              movu.b  1[r3], r4
  FFF6BD0B  6845              shlr    #4, r5
  FFF6BD0D  E305              mov.l   r5, 8+var_8[sp]
  FFF6BD0F  6114              cmp     #1, r4
  FFF6BD11  2122              bne.b   loc_FFF6BD33  ; XREF OUT: 0xFFF6BD33:loc_FFF6BD33
  FFF6BD13  7605E803          cmp     #3E8h, r5
  FFF6BD17  221C              bgeu.b  loc_FFF6BD33  ; XREF OUT: 0xFFF6BD33:loc_FFF6BD33
  FFF6BD19  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BD1F  BACD              movu.w  16h[r4], r5
  FFF6BD21  6105              cmp     #0, r5
  FFF6BD23  2010              beq.b   loc_FFF6BD33  ; XREF OUT: 0xFFF6BD33:loc_FFF6BD33
  FFF6BD25  39A9FF            bsr.w   sub_FFF6BCCE  ; XREF OUT: 0xFFF6BCCE:sub_FFF6BCCE
  FFF6BD28  FC0712            neg     r1, r2
  FFF6BD2B  6601              mov.l   #0, r1
  FFF6BD2D  05CAA3FF          bsr.a   sub_FFF660F7  ; XREF OUT: 0xFFF660F7:sub_FFF660F7
  FFF6BD31  6702              rtsd    #2
loc_FFF6BD33:
  ; XREF IN: 0xFFF6BD11(Code_Near_Jump), 0xFFF6BD17(Code_Near_Jump), 0xFFF6BD23(Code_Near_Jump)
  FFF6BD33  399BFF            bsr.w   sub_FFF6BCCE  ; XREF OUT: 0xFFF6BCCE:sub_FFF6BCCE
  FFF6BD36  7E11              neg     r1
  FFF6BD38  0520A4FF          bsr.a   sub_FFF66158  ; XREF OUT: 0xFFF66158:sub_FFF66158
loc_FFF6BD3C:
  ; XREF IN: 0xFFF6BCF6(Code_Near_Jump)
  FFF6BD3C  6702              rtsd    #2
