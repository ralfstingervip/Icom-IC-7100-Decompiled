; ============================================================================
; Function: sub_FFF68F3A
; Address:  0xFFF68F3A - 0xFFF68F71 (size=55 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF68F3A:
  ; XREF IN: 0xFFF69186(Data_Offset)
  FFF68F3A  7EA6              push.l  r6
  FFF68F3C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68F42  B94D              movu.w  0Ah[r4], r5
  FFF68F44  EF16              mov.l   r1, r6
  FFF68F46  7555D0            cmp     #-30h, r5
  FFF68F49  1D                bne.s   loc_FFF68F4E  ; XREF OUT: 0xFFF68F4E:loc_FFF68F4E
  FFF68F4A  052530FD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF68F4E:
  ; XREF IN: 0xFFF68F49(Code_Near_Jump)
  FFF68F4E  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68F54  F84425            mov.b   #25h, [r4] ; '%'
  FFF68F57  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF68F5D  F84401            mov.b   #1, [r4]
  FFF68F60  F86401            mov.b   #1, [r6]
  FFF68F63  6602              mov.l   #0, r2
  FFF68F65  754158            mov.l   #58h, r1 ; 'X'
  FFF68F68  05BD80FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF68F6C  6641              mov.l   #4, r1
  FFF68F6E  3F6601            rtsd    #4, r6-r6
