; ============================================================================
; Function: sub_FFF3D47B
; Address:  0xFFF3D47B - 0xFFF3D4AC (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D6E6 (sub_FFF3D613) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3D468 (sub_FFF3D468) [Code_Near_Call]
; ============================================================================

sub_FFF3D47B:
  ; XREF IN: 0xFFF3D6E6(Code_Near_Call)
  FFF3D47B  6E67              pushm   r6-r7
  FFF3D47D  FB62B2360000      mov.l   #byte_36B2, r6  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D483  FB42E9C30000      mov.l   #byte_C3E9, r4  ; XREF OUT: 0x0000C3E9:byte_C3E9
  FFF3D489  C4462E            mov.b   [r4], 2Eh[r6]
  FFF3D48C  C5460230          mov.b   2[r4], 30h[r6]
  FFF3D490  C546012F          mov.b   1[r4], 2Fh[r6]
  FFF3D494  C546032D          mov.b   3[r4], 2Dh[r6]
  FFF3D498  5B22              movu.b  r2, r2
  FFF3D49A  39CEFF            bsr.w   sub_FFF3D468  ; XREF OUT: 0xFFF3D468:sub_FFF3D468
  FFF3D49D  6607              mov.l   #0, r7
  FFF3D49F  6101              cmp     #0, r1
  FFF3D4A1  16                beq.s   loc_FFF3D4A7  ; XREF OUT: 0xFFF3D4A7:loc_FFF3D4A7
  FFF3D4A2  3C6202            mov.b   #2, 2[r6]
  FFF3D4A5  6617              mov.l   #1, r7
loc_FFF3D4A7:
  ; XREF IN: 0xFFF3D4A1(Code_Near_Jump)
  FFF3D4A7  EF71              mov.l   r7, r1
  FFF3D4A9  3F6702            rtsd    #8, r6-r7
