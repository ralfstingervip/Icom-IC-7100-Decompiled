; ============================================================================
; Function: sub_FFF0A93A
; Address:  0xFFF0A93A - 0xFFF0A95B (size=33 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF0A920 (sub_FFF0A920) [Code_Near_Call]
; ============================================================================

sub_FFF0A93A:
  ; XREF IN: 0xFFF7DCAC(Data_Offset)
  FFF0A93A  6E67              pushm   r6-r7
  FFF0A93C  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A942  B0D9              movu.b  3[r5], r1
  FFF0A944  6616              mov.l   #1, r6
  FFF0A946  39A1D9            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF0A949  711700            add     #0, r1, r7
  FFF0A94C  12                beq.s   loc_FFF0A956  ; XREF OUT: 0xFFF0A956:loc_FFF0A956
  FFF0A94D  39D3FF            bsr.w   sub_FFF0A920  ; XREF OUT: 0xFFF0A920:sub_FFF0A920
  FFF0A950  4717              cmp     r1, r7
  FFF0A952  2A04              bgt.b   loc_FFF0A956  ; XREF OUT: 0xFFF0A956:loc_FFF0A956
  FFF0A954  6606              mov.l   #0, r6
loc_FFF0A956:
  ; XREF IN: 0xFFF0A94C(Code_Near_Jump), 0xFFF0A952(Code_Near_Jump)
  FFF0A956  EF61              mov.l   r6, r1
  FFF0A958  3F6702            rtsd    #8, r6-r7
