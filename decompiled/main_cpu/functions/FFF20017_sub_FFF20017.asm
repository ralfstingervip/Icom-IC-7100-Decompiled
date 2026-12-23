; ============================================================================
; Function: sub_FFF20017
; Address:  0xFFF20017 - 0xFFF20046 (size=47 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4B45C (sub_FFF4B45C) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20017:
  ; XREF IN: 0xFFF7F824(Data_Offset)
  FFF20017  7EA6              push.l  r6
  FFF20019  0543B402          bsr.a   sub_FFF4B45C  ; XREF OUT: 0xFFF4B45C:sub_FFF4B45C
  FFF2001D  EF16              mov.l   r1, r6
  FFF2001F  FB226600F2FF      mov.l   #sub_FFF20066, r2  ; XREF OUT: 0xFFF20066:sub_FFF20066
  FFF20025  FB124600F2FF      mov.l   #sub_FFF20046, r1  ; XREF OUT: 0xFFF20046:sub_FFF20046
  FFF2002B  6604              mov.l   #0, r4
  FFF2002D  7543C8            mov.l   #-38h, r3
  FFF20030  3920EC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20033  FB521AD60000      mov.l   #byte_D61A, r5  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF20039  6016              sub     #1, r6
  FFF2003B  6611              mov.l   #1, r1
  FFF2003D  455602            cmp     2[r5], r6
  FFF20040  1B                bne.s   loc_FFF20043  ; XREF OUT: 0xFFF20043:loc_FFF20043
  FFF20041  6641              mov.l   #4, r1
loc_FFF20043:
  ; XREF IN: 0xFFF20040(Code_Near_Jump)
  FFF20043  3F6601            rtsd    #4, r6-r6
