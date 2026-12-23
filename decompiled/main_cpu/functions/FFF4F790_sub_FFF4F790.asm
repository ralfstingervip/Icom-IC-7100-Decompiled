; ============================================================================
; Function: sub_FFF4F790
; Address:  0xFFF4F790 - 0xFFF4F7BB (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6B8A6 (sub_FFF6B843) [Code_Near_Call]
; ============================================================================

sub_FFF4F790:
  ; XREF IN: 0xFFF6B8A6(Code_Near_Call)
  FFF4F790  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F796  F054              bset    #4, [r5].b
  FFF4F798  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F79E  FB42F2E80000      mov.l   #byte_E8F2, r4  ; XREF OUT: 0x0000E8F2:byte_E8F2
  FFF4F7A4  F054              bset    #4, [r5].b
  FFF4F7A6  F84400            mov.b   #0, [r4]
  FFF4F7A9  6624              mov.l   #2, r4
  FFF4F7AB  FB52483E0000      mov.l   #byte_3E48, r5  ; XREF OUT: 0x00003E48:byte_3E48
loc_FFF4F7B1:
  ; XREF IN: 0xFFF4F7B8(Code_Near_Jump)
  FFF4F7B1  F85400            mov.b   #0, [r5]
  FFF4F7B4  6245              add     #4, r5
  FFF4F7B6  6014              sub     #1, r4
  FFF4F7B8  21F9              bne.b   loc_FFF4F7B1  ; XREF OUT: 0xFFF4F7B1:loc_FFF4F7B1
  FFF4F7BA  02                rts
