; ============================================================================
; Function: sub_FFF362FF
; Address:  0xFFF362FF - 0xFFF36356 (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7E4 (sub_FFF1B771) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3641A (sub_FFF3641A) [Code_Near_Call]
;   -> 0xFFF3651D (sub_FFF3651D) [Code_Near_Call]
;   -> 0xFFF3653D (sub_FFF3653D) [Code_Near_Call]
;   -> 0xFFF36573 (sub_FFF36573) [Code_Near_Call]
;   -> 0xFFF36512 (sub_FFF36512) [Code_Near_Jump]
; ============================================================================

sub_FFF362FF:
  ; XREF IN: 0xFFF1B7E4(Code_Near_Call)
  FFF362FF  7EA6              push.l  r6
  FFF36301  391901            bsr.w   sub_FFF3641A  ; XREF OUT: 0xFFF3641A:sub_FFF3641A
  FFF36304  FB1284070000      mov.l   #byte_784, r1  ; XREF OUT: 0x00000784:byte_784
  FFF3630A  754310            mov.l   #10h, r3
  FFF3630D  6602              mov.l   #0, r2
  FFF3630F  7F88              sstr.b
  FFF36311  6601              mov.l   #0, r1
  FFF36313  FB52CCB10000      mov.l   #byte_B1CC, r5  ; XREF OUT: 0x0000B1CC:byte_B1CC
  FFF36319  C351              mov.b   r1, [r5]
  FFF3631B  FB52CBB10000      mov.l   #byte_B1CB, r5  ; XREF OUT: 0x0000B1CB:byte_B1CB
  FFF36321  F057              bset    #7, [r5].b
  FFF36323  FB6284070000      mov.l   #byte_784, r6  ; XREF OUT: 0x00000784:byte_784
  FFF36329  F86400            mov.b   #0, [r6]
  FFF3632C  F96E01000223      mov.l   #230200h, 4[r6]
  FFF36332  F969042107        mov.w   #721h, 8[r6]
  FFF36337  A0E9              mov.l   r1, 0Ch[r6]
  FFF36339  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3633F  3CD600            mov.b   #0, 16h[r5]
  FFF36342  39DB01            bsr.w   sub_FFF3651D  ; XREF OUT: 0xFFF3651D:sub_FFF3651D
  FFF36345  A869              mov.l   4[r6], r1
  FFF36347  39F601            bsr.w   sub_FFF3653D  ; XREF OUT: 0xFFF3653D:sub_FFF3653D
  FFF3634A  B961              movu.w  8[r6], r1
  FFF3634C  392702            bsr.w   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
  FFF3634F  B3E9              movu.b  0Fh[r6], r1
  FFF36351  7EB6              pop     r6
  FFF36353  38BF01            bra.w   sub_FFF36512  ; XREF OUT: 0xFFF36512:sub_FFF36512
