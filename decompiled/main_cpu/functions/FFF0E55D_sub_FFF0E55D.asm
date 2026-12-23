; ============================================================================
; Function: sub_FFF0E55D
; Address:  0xFFF0E55D - 0xFFF0E5BE (size=97 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF05ADE (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0F9A3 (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF0F9F9 (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF0FA3D (sub_FFF0F95F) [Code_Near_Call]
;   <- 0xFFF2178B (sub_FFF21764) [Code_Near_Call]
;   <- 0xFFF229DC (sub_FFF229AE) [Code_Near_Call]
;   <- 0xFFF29A2A (sub_FFF299ED) [Code_Near_Call]
;   <- 0xFFF3A151 (sub_FFF3A11E) [Code_Near_Call]
;   <- 0xFFF3A170 (sub_FFF3A11E) [Code_Near_Jump]
;   <- 0xFFF3ED18 (sub_FFF3EC8D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
; ============================================================================

sub_FFF0E55D:
  ; XREF IN: 0xFFF05ADE(Code_Near_Call), 0xFFF0F9A3(Code_Near_Call), 0xFFF0F9F9(Code_Near_Call), 0xFFF0FA3D(Code_Near_Call), 0xFFF2178B(Code_Near_Call), 0xFFF229DC(Code_Near_Call), 0xFFF29A2A(Code_Near_Call), 0xFFF3A151(Code_Near_Call), ... (+2)
  FFF0E55D  6E68              pushm   r6-r8
  FFF0E55F  EF18              mov.l   r1, r8
  FFF0E561  EC11              mov.l   [r1], r1
  FFF0E563  EF26              mov.l   r2, r6
  FFF0E565  EF37              mov.l   r3, r7
  FFF0E567  39D9FF            bsr.w   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF0E56A  7C71              btst    #7, r1
  FFF0E56C  204D              beq.b   loc_FFF0E5B9  ; XREF OUT: 0xFFF0E5B9:loc_FFF0E5B9
  FFF0E56E  FC3776            xor     r7, r6
  FFF0E571  7A71              bclr    #7, r1
  FFF0E573  5B66              movu.b  r6, r6
  FFF0E575  5B11              movu.b  r1, r1
  FFF0E577  6106              cmp     #0, r6
  FFF0E579  211C              bne.b   loc_FFF0E595  ; XREF OUT: 0xFFF0E595:loc_FFF0E595
  FFF0E57B  FB321EAF0000      mov.l   #byte_AF1E, r3  ; XREF OUT: 0x0000AF1E:byte_AF1E
  FFF0E581  4431              cmp     [r3], r1
  FFF0E583  2904              blt.b   loc_FFF0E587  ; XREF OUT: 0xFFF0E587:loc_FFF0E587
  FFF0E585  6601              mov.l   #0, r1
loc_FFF0E587:
  ; XREF IN: 0xFFF0E583(Code_Near_Jump)
  FFF0E587  6C11              shll    #1, r1
  FFF0E589  FB426C060000      mov.l   #byte_66C, r4  ; XREF OUT: 0x0000066C:byte_66C
  FFF0E58F  6C21              shll    #2, r1
  FFF0E591  4B14              add     r1, r4
  FFF0E593  2E1F              bra.b   loc_FFF0E5B2  ; XREF OUT: 0xFFF0E5B2:loc_FFF0E5B2
loc_FFF0E595:
  ; XREF IN: 0xFFF0E579(Code_Near_Jump)
  FFF0E595  6101              cmp     #0, r1
  FFF0E597  19                bne.s   loc_FFF0E5A0  ; XREF OUT: 0xFFF0E5A0:loc_FFF0E5A0
  FFF0E598  FB321EAF0000      mov.l   #byte_AF1E, r3  ; XREF OUT: 0x0000AF1E:byte_AF1E
  FFF0E59E  5831              movu.b  [r3], r1
loc_FFF0E5A0:
  ; XREF IN: 0xFFF0E597(Code_Near_Jump)
  FFF0E5A0  6011              sub     #1, r1
  FFF0E5A2  5B11              movu.b  r1, r1
  FFF0E5A4  6C11              shll    #1, r1
  FFF0E5A6  FB426C060000      mov.l   #byte_66C, r4  ; XREF OUT: 0x0000066C:byte_66C
  FFF0E5AC  6C21              shll    #2, r1
  FFF0E5AE  4B14              add     r1, r4
  FFF0E5B0  6244              add     #4, r4
loc_FFF0E5B2:
  ; XREF IN: 0xFFF0E593(Code_Near_Jump)
  FFF0E5B2  E048              mov.l   [r4], [r8]
  FFF0E5B4  6611              mov.l   #1, r1
  FFF0E5B6  3F6803            rtsd    #0Ch, r6-r8
loc_FFF0E5B9:
  ; XREF IN: 0xFFF0E56C(Code_Near_Jump)
  FFF0E5B9  6601              mov.l   #0, r1
  FFF0E5BB  3F6803            rtsd    #0Ch, r6-r8
