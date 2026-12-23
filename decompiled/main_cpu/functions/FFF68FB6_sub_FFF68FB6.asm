; ============================================================================
; Function: sub_FFF68FB6
; Address:  0xFFF68FB6 - 0xFFF68FED (size=55 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF68FB6:
  ; XREF IN: 0xFFF691C7(Data_Offset)
  FFF68FB6  7EA6              push.l  r6
  FFF68FB8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68FBE  B94D              movu.w  0Ah[r4], r5
  FFF68FC0  EF16              mov.l   r1, r6
  FFF68FC2  7555D0            cmp     #-30h, r5
  FFF68FC5  1D                bne.s   loc_FFF68FCA  ; XREF OUT: 0xFFF68FCA:loc_FFF68FCA
  FFF68FC6  05A92FFD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF68FCA:
  ; XREF IN: 0xFFF68FC5(Code_Near_Jump)
  FFF68FCA  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68FD0  F84425            mov.b   #25h, [r4] ; '%'
  FFF68FD3  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF68FD9  F84401            mov.b   #1, [r4]
  FFF68FDC  F86401            mov.b   #1, [r6]
  FFF68FDF  6602              mov.l   #0, r2
  FFF68FE1  754158            mov.l   #58h, r1 ; 'X'
  FFF68FE4  054180FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF68FE8  6641              mov.l   #4, r1
  FFF68FEA  3F6601            rtsd    #4, r6-r6
