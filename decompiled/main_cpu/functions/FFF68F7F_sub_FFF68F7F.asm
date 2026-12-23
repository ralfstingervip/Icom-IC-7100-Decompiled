; ============================================================================
; Function: sub_FFF68F7F
; Address:  0xFFF68F7F - 0xFFF68FB6 (size=55 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF68F7F:
  ; XREF IN: 0xFFF691AF(Data_Offset)
  FFF68F7F  7EA6              push.l  r6
  FFF68F81  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68F87  B94D              movu.w  0Ah[r4], r5
  FFF68F89  EF16              mov.l   r1, r6
  FFF68F8B  7555D0            cmp     #-30h, r5
  FFF68F8E  1D                bne.s   loc_FFF68F93  ; XREF OUT: 0xFFF68F93:loc_FFF68F93
  FFF68F8F  05E02FFD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF68F93:
  ; XREF IN: 0xFFF68F8E(Code_Near_Jump)
  FFF68F93  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68F99  F84425            mov.b   #25h, [r4] ; '%'
  FFF68F9C  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF68FA2  F84401            mov.b   #1, [r4]
  FFF68FA5  F86401            mov.b   #1, [r6]
  FFF68FA8  6602              mov.l   #0, r2
  FFF68FAA  754158            mov.l   #58h, r1 ; 'X'
  FFF68FAD  057880FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF68FB1  6641              mov.l   #4, r1
  FFF68FB3  3F6601            rtsd    #4, r6-r6
