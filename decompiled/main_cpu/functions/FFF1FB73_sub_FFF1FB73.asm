; ============================================================================
; Function: sub_FFF1FB73
; Address:  0xFFF1FB73 - 0xFFF1FB8A (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF1FB73:
  ; XREF IN: 0xFFF7F764(Data_Offset)
  FFF1FB73  FB2299FBF1FF      mov.l   #sub_FFF1FB99, r2  ; XREF OUT: 0xFFF1FB99:sub_FFF1FB99
  FFF1FB79  FB128AFBF1FF      mov.l   #sub_FFF1FB8A, r1  ; XREF OUT: 0xFFF1FB8A:sub_FFF1FB8A
  FFF1FB7F  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FB84  3990FD            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1FB87  6611              mov.l   #1, r1
  FFF1FB89  02                rts
