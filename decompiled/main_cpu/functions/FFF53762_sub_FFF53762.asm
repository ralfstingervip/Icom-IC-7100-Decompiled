; ============================================================================
; Function: sub_FFF53762
; Address:  0xFFF53762 - 0xFFF537AD (size=75 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3456A (sub_FFF34566) [Code_Near_Call]
;   <- 0xFFF3891F (sub_FFF3891B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF53CC9 (sub_FFF53CC9) [Code_Near_Call]
;   -> 0xFFF4F744 (sub_FFF4F744) [Code_Near_Call]
; ============================================================================

sub_FFF53762:
  ; XREF IN: 0xFFF3456A(Code_Near_Call), 0xFFF3891F(Code_Near_Call)
  FFF53762  7EA6              push.l  r6
  FFF53764  39EC07            bsr.w   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF53767  6606              mov.l   #0, r6
  FFF53769  6101              cmp     #0, r1
  FFF5376B  210D              bne.b   loc_FFF53778  ; XREF OUT: 0xFFF53778:loc_FFF53778
  FFF5376D  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF53773  F84403            mov.b   #3, [r4]
  FFF53776  2E12              bra.b   loc_FFF53788  ; XREF OUT: 0xFFF53788:loc_FFF53788
loc_FFF53778:
  ; XREF IN: 0xFFF5376B(Code_Near_Jump)
  FFF53778  395105            bsr.w   sub_FFF53CC9  ; XREF OUT: 0xFFF53CC9:sub_FFF53CC9
  FFF5377B  6101              cmp     #0, r1
  FFF5377D  200F              beq.b   loc_FFF5378C  ; XREF OUT: 0xFFF5378C:loc_FFF5378C
  FFF5377F  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF53785  F8440D            mov.b   #0Dh, [r4]
loc_FFF53788:
  ; XREF IN: 0xFFF53776(Code_Near_Jump)
  FFF53788  6616              mov.l   #1, r6
  FFF5378A  2E1E              bra.b   loc_FFF537A8  ; XREF OUT: 0xFFF537A8:loc_FFF537A8
loc_FFF5378C:
  ; XREF IN: 0xFFF5377D(Code_Near_Jump)
  FFF5378C  FB12C6F10000      mov.l   #byte_F1C6, r1  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53792  05B2BFFF          bsr.a   sub_FFF4F744  ; XREF OUT: 0xFFF4F744:sub_FFF4F744
  FFF53796  FB42E5F10000      mov.l   #byte_F1E5, r4  ; XREF OUT: 0x0000F1E5:byte_F1E5
  FFF5379C  F84401            mov.b   #1, [r4]
  FFF5379F  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF537A5  F84400            mov.b   #0, [r4]
loc_FFF537A8:
  ; XREF IN: 0xFFF5378A(Code_Near_Jump)
  FFF537A8  EF61              mov.l   r6, r1
  FFF537AA  3F6601            rtsd    #4, r6-r6
