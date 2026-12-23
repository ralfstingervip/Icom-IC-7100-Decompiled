; ============================================================================
; Function: sub_FFF37373
; Address:  0xFFF37373 - 0xFFF3739C (size=41 bytes, chunks=1)
; ============================================================================

sub_FFF37373:
  FFF37373  6040              sub     #4, sp
  FFF37375  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3737B  F9462400          mov.l   #0, 90h[r4]
  FFF3737F  5B14              movu.b  r1, r4
  FFF37381  FB520CFEF7FF      mov.l   #unk_FFF7FE0C, r5  ; XREF OUT: 0xFFF7FE0C:unk_FFF7FE0C
  FFF37387  751430            mul     #30h, r4 ; '0'
  FFF3738A  4B45              add     r4, r5
  FFF3738C  EC54              mov.l   [r5], r4
  FFF3738E  F80402            mov.b   #2, 4+var_4[sp]
  FFF37391  6104              cmp     #0, r4
  FFF37393  15                beq.s   loc_FFF37398  ; XREF OUT: 0xFFF37398:loc_FFF37398
  FFF37394  EF01              mov.l   sp, r1
  FFF37396  7F14              jsr     r4
loc_FFF37398:
  ; XREF IN: 0xFFF37393(Code_Near_Jump)
  FFF37398  5801              movu.b  4+var_4[sp], r1
  FFF3739A  6701              rtsd    #1
