; ============================================================================
; Function: sub_FFF6596A
; Address:  0xFFF6596A - 0xFFF6599C (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65887 (sub_FFF6587F) [Code_Near_Call]
; ============================================================================

sub_FFF6596A:
  ; XREF IN: 0xFFF65887(Code_Near_Call)
  FFF6596A  5B13              movu.b  r1, r3
  FFF6596C  755334            cmp     #34h, r3 ; '4'
  FFF6596F  15                beq.s   loc_FFF65974  ; XREF OUT: 0xFFF65974:loc_FFF65974
  FFF65970  755335            cmp     #35h, r3 ; '5'
  FFF65973  1C                bne.s   loc_FFF65977  ; XREF OUT: 0xFFF65977:loc_FFF65977
loc_FFF65974:
  ; XREF IN: 0xFFF6596F(Code_Near_Jump)
  FFF65974  754333            mov.l   #33h, r3 ; '3'
loc_FFF65977:
  ; XREF IN: 0xFFF65973(Code_Near_Jump)
  FFF65977  FB42E478F8FF      mov.l   #unk_FFF878E4, r4  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
  FFF6597D  714104            add     #4, r4, r1
  FFF65980  6602              mov.l   #0, r2
loc_FFF65982:
  ; XREF IN: 0xFFF65999(Code_Near_Jump)
  FFF65982  4413              cmp     [r1], r3
  FFF65984  210C              bne.b   loc_FFF65990  ; XREF OUT: 0xFFF65990:loc_FFF65990
  FFF65986  6C32              shll    #3, r2
  FFF65988  4B24              add     r2, r4
  FFF6598A  EC45              mov.l   [r4], r5
  FFF6598C  F85400            mov.b   #0, [r5]
  FFF6598F  02                rts
loc_FFF65990:
  ; XREF IN: 0xFFF65984(Code_Near_Jump)
  FFF65990  6212              add     #1, r2
  FFF65992  5B22              movu.b  r2, r2
  FFF65994  6281              add     #8, r1
  FFF65996  755210            cmp     #10h, r2
  FFF65999  29E9              blt.b   loc_FFF65982  ; XREF OUT: 0xFFF65982:loc_FFF65982
  FFF6599B  02                rts
