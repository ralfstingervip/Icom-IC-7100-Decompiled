; ============================================================================
; Function: sub_FFF1FC46
; Address:  0xFFF1FC46 - 0xFFF1FC5D (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF1FC46:
  ; XREF IN: 0xFFF7F78C(Data_Offset)
  FFF1FC46  FB225DFCF1FF      mov.l   #sub_FFF1FC5D, r2  ; XREF OUT: 0xFFF1FC5D:sub_FFF1FC5D
  FFF1FC4C  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FC52  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FC57  39BDFC            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1FC5A  6611              mov.l   #1, r1
  FFF1FC5C  02                rts
