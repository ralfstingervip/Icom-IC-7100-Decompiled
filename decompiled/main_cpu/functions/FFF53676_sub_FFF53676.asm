; ============================================================================
; Function: sub_FFF53676
; Address:  0xFFF53676 - 0xFFF536AF (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF345A9 (sub_FFF345A5) [Code_Near_Call]
;   <- 0xFFF38943 (sub_FFF3893F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF53CC9 (sub_FFF53CC9) [Code_Near_Call]
;   -> 0xFFF4F744 (sub_FFF4F744) [Code_Near_Call]
; ============================================================================

sub_FFF53676:
  ; XREF IN: 0xFFF345A9(Code_Near_Call), 0xFFF38943(Code_Near_Call)
  FFF53676  7EA6              push.l  r6
  FFF53678  395106            bsr.w   sub_FFF53CC9  ; XREF OUT: 0xFFF53CC9:sub_FFF53CC9
  FFF5367B  6606              mov.l   #0, r6
  FFF5367D  6101              cmp     #0, r1
  FFF5367F  200F              beq.b   loc_FFF5368E  ; XREF OUT: 0xFFF5368E:loc_FFF5368E
  FFF53681  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF53687  F8440D            mov.b   #0Dh, [r4]
  FFF5368A  6616              mov.l   #1, r6
  FFF5368C  2E1E              bra.b   loc_FFF536AA  ; XREF OUT: 0xFFF536AA:loc_FFF536AA
loc_FFF5368E:
  ; XREF IN: 0xFFF5367F(Code_Near_Jump)
  FFF5368E  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53694  05B0C0FF          bsr.a   sub_FFF4F744  ; XREF OUT: 0xFFF4F744:sub_FFF4F744
  FFF53698  FB42E5F10000      mov.l   #byte_F1E5, r4  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF5369E  F84402            mov.b   #2, [r4]
  FFF536A1  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF536A7  F84400            mov.b   #0, [r4]
loc_FFF536AA:
  ; XREF IN: 0xFFF5368C(Code_Near_Jump)
  FFF536AA  EF61              mov.l   r6, r1
  FFF536AC  3F6601            rtsd    #4, r6-r6
