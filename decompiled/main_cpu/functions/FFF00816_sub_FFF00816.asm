; ============================================================================
; Function: sub_FFF00816
; Address:  0xFFF00816 - 0xFFF00846 (size=48 bytes, chunks=1)
; ============================================================================

sub_FFF00816:
  ; XREF IN: 0xFFF017AC(Data_Offset)
  FFF00816  EF13              mov.l   r1, r3
  FFF00818  AC9D              mov.l   4Ch[r1], r5
  FFF0081A  FB224417F0FF      mov.l   #unk_FFF01744, r2  ; XREF OUT: 0xFFF01744:unk_FFF01744
  FFF00820  6601              mov.l   #0, r1
  FFF00822  06A00C25          tst     [r2].l, r5
  FFF00826  15                beq.s   loc_FFF0082B  ; XREF OUT: 0xFFF0082B:loc_FFF0082B
  FFF00827  FB16FF            mov.l   #-1, r1
  FFF0082A  02                rts
loc_FFF0082B:
  ; XREF IN: 0xFFF00826(Code_Near_Jump)
  FFF0082B  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00831  5852              movu.b  [r5], r2
  FFF00833  6102              cmp     #0, r2
  FFF00835  2010              beq.b   loc_FFF00845  ; XREF OUT: 0xFFF00845:loc_FFF00845
  FFF00837  6012              sub     #1, r2
  FFF00839  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF0083F  6C22              shll    #2, r2
  FFF00841  4B24              add     r2, r4
  FFF00843  E343              mov.l   r3, [r4]
loc_FFF00845:
  ; XREF IN: 0xFFF00835(Code_Near_Jump)
  FFF00845  02                rts
