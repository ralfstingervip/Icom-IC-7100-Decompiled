; ============================================================================
; Function: sub_FFF01050
; Address:  0xFFF01050 - 0xFFF0107E (size=46 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF01612 (sub_FFF01612) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF01050:
  ; XREF IN: 0xFFF00672(Data_Offset)
  FFF01050  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF01056  5852              movu.b  [r5], r2
  FFF01058  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF0105E  7125FF            add     #-1, r2, r5
  FFF01061  6C25              shll    #2, r5
  FFF01063  4B54              add     r5, r4
  FFF01065  E341              mov.l   r1, [r4]
  FFF01067  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF0106D  6614              mov.l   #1, r4
  FFF0106F  FE0254            mov.b   r4, [r2, r5]
  FFF01072  EC11              mov.l   [r1], r1
  FFF01074  5B11              movu.b  r1, r1
  FFF01076  059C0500          bsr.a   sub_FFF01612  ; XREF OUT: 0xFFF01612:sub_FFF01612
  FFF0107A  0451F9FF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
