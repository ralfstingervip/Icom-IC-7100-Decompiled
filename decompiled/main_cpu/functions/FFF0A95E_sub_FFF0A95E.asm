; ============================================================================
; Function: sub_FFF0A95E
; Address:  0xFFF0A95E - 0xFFF0A97C (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
; ============================================================================

sub_FFF0A95E:
  ; XREF IN: 0xFFF7DCCC(Data_Offset)
  FFF0A95E  7EA6              push.l  r6
  FFF0A960  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A966  B0D9              movu.b  3[r5], r1
  FFF0A968  6616              mov.l   #1, r6
  FFF0A96A  397DD9            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF0A96D  6101              cmp     #0, r1
  FFF0A96F  10                beq.s   loc_FFF0A977  ; XREF OUT: 0xFFF0A977:loc_FFF0A977
  FFF0A970  75511E            cmp     #1Eh, r1
  FFF0A973  2A04              bgt.b   loc_FFF0A977  ; XREF OUT: 0xFFF0A977:loc_FFF0A977
  FFF0A975  6606              mov.l   #0, r6
loc_FFF0A977:
  ; XREF IN: 0xFFF0A96F(Code_Near_Jump), 0xFFF0A973(Code_Near_Jump)
  FFF0A977  EF61              mov.l   r6, r1
  FFF0A979  3F6601            rtsd    #4, r6-r6
