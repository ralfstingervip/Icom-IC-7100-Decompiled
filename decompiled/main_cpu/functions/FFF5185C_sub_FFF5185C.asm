; ============================================================================
; Function: sub_FFF5185C
; Address:  0xFFF5185C - 0xFFF518BD (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51A58 (sub_FFF51A56) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
; ============================================================================

sub_FFF5185C:
  ; XREF IN: 0xFFF51A58(Code_Near_Call)
  FFF5185C  6E6B              pushm   r6-r11
  FFF5185E  664B              mov.l   #4, r11
  FFF51860  660A              mov.l   #0, r10
  FFF51862  FB82680D0000      mov.l   #byte_D68, r8  ; XREF OUT: 0x00000D68:byte_D68
  FFF51868  FB72440D0000      mov.l   #byte_D44, r7  ; XREF OUT: 0x00000D44:byte_D44
  FFF5186E  FB62D40C0000      mov.l   #byte_CD4, r6  ; XREF OUT: 0x00000CD4:byte_CD4
loc_FFF51874:
  ; XREF IN: 0xFFF518B8(Code_Near_Jump)
  FFF51874  5C85              movu.w  [r8], r5
  FFF51876  7555FF            cmp     #-1, r5
  FFF51879  2034              beq.b   loc_FFF518AD  ; XREF OUT: 0xFFF518AD:loc_FFF518AD
  FFF5187B  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51881  4BA5              add     r10, r5
  FFF51883  5D5452            movu.w  0A4h[r5], r4
  FFF51886  EF61              mov.l   r6, r1
  FFF51888  5B49              movu.b  r4, r9
  FFF5188A  EF92              mov.l   r9, r2
  FFF5188C  39B9F0            bsr.w   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
  FFF5188F  EF91              mov.l   r9, r1
  FFF51891  05FF7600          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF51895  6101              cmp     #0, r1
  FFF51897  2013              beq.b   loc_FFF518AA  ; XREF OUT: 0xFFF518AA:loc_FFF518AA
  FFF51899  6612              mov.l   #1, r2
  FFF5189B  EF91              mov.l   r9, r1
  FFF5189D  0558B8FF          bsr.a   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF518A1  7701FFFF00        cmp     #0FFFFh, r1
  FFF518A6  FCD071            scne.b  [r7]
  FFF518A9  0C                bra.s   loc_FFF518AD  ; XREF OUT: 0xFFF518AD:loc_FFF518AD
loc_FFF518AA:
  ; XREF IN: 0xFFF51897(Code_Near_Jump)
  FFF518AA  F87401            mov.b   #1, [r7]
loc_FFF518AD:
  ; XREF IN: 0xFFF51879(Code_Near_Jump), 0xFFF518A9(Code_Near_Jump)
  FFF518AD  6217              add     #1, r7
  FFF518AF  6228              add     #2, r8
  FFF518B1  622A              add     #2, r10
  FFF518B3  716610            add     #10h, r6, r6
  FFF518B6  601B              sub     #1, r11
  FFF518B8  21BC              bne.b   loc_FFF51874  ; XREF OUT: 0xFFF51874:loc_FFF51874
  FFF518BA  3F6B06            rtsd    #18h, r6-r11
