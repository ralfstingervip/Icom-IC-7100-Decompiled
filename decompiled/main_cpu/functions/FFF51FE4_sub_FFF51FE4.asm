; ============================================================================
; Function: sub_FFF51FE4
; Address:  0xFFF51FE4 - 0xFFF52032 (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51FBB (sub_FFF51E7A) [Code_Near_Call]
; ============================================================================

sub_FFF51FE4:
  ; XREF IN: 0xFFF51FBB(Code_Near_Call)
  FFF51FE4  EF1F              mov.l   r1, r15
  FFF51FE6  B01D              movu.b  1[r1], r5
  FFF51FE8  5812              movu.b  [r1], r2
  FFF51FEA  6C85              shll    #8, r5
  FFF51FEC  491502            add     2[r1], r5
  FFF51FEF  751264            mul     #64h, r2 ; 'd'
  FFF51FF2  751564            mul     #64h, r5 ; 'd'
  FFF51FF5  FD74853C          div     #3Ch, r5 ; '<'
  FFF51FF9  FD7885E803        div     #3E8h, r5
  FFF51FFE  4B25              add     r2, r5
  FFF52000  6601              mov.l   #0, r1
  FFF52002  5F54              movu.w  r5, r4
loc_FFF52004:
  ; XREF IN: 0xFFF52018(Code_Near_Jump)
  FFF52004  EF15              mov.l   r1, r5
  FFF52006  7615DC05          mul     #5DCh, r5
  FFF5200A  7255EE02          add     #2EEh, r5, r5
  FFF5200E  4754              cmp     r5, r4
  FFF52010  290A              blt.b   loc_FFF5201A  ; XREF OUT: 0xFFF5201A:loc_FFF5201A
  FFF52012  6211              add     #1, r1
  FFF52014  5B11              movu.b  r1, r1
  FFF52016  61C1              cmp     #0Ch, r1
  FFF52018  2BEC              ble.b   loc_FFF52004  ; XREF OUT: 0xFFF52004:loc_FFF52004
loc_FFF5201A:
  ; XREF IN: 0xFFF52010(Code_Near_Jump)
  FFF5201A  59F503            movu.b  3[r15], r5
  FFF5201D  EF14              mov.l   r1, r4
  FFF5201F  75143C            mul     #3Ch, r4 ; '<'
  FFF52022  755557            cmp     #57h, r5 ; 'W'
  FFF52025  1D                bne.s   loc_FFF5202A  ; XREF OUT: 0xFFF5202A:loc_FFF5202A
  FFF52026  FB56FF            mov.l   #-1, r5
  FFF52029  0B                bra.s   loc_FFF5202C  ; XREF OUT: 0xFFF5202C:loc_FFF5202C
loc_FFF5202A:
  ; XREF IN: 0xFFF52025(Code_Near_Jump)
  FFF5202A  6615              mov.l   #1, r5
loc_FFF5202C:
  ; XREF IN: 0xFFF52029(Code_Near_Jump)
  FFF5202C  FF3145            mul     r4, r5, r1
  FFF5202F  DF11              mov.w   r1, r1
  FFF52031  02                rts
