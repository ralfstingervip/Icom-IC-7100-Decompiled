; ============================================================================
; Function: sub_FFF51680
; Address:  0xFFF51680 - 0xFFF516BA (size=58 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2DC36 (sub_FFF2DC36) [Code_Near_Call]
;   -> 0xFFF591D5 (sub_FFF591D5) [Code_Near_Call]
;   -> 0xFFF3F409 (sub_FFF3F409) [Code_Near_Call]
; ============================================================================

sub_FFF51680:
  ; XREF IN: 0xFFF516F8(Data_Offset)
  FFF51680  6E67              pushm   r6-r7
  FFF51682  6040              sub     #4, sp
  FFF51684  EF12              mov.l   r1, r2
  FFF51686  F84404            mov.b   #4, [r4]
  FFF51689  EF01              mov.l   sp, r1
  FFF5168B  6613              mov.l   #1, r3
  FFF5168D  EF47              mov.l   r4, r7
  FFF5168F  05A7C5FD          bsr.a   sub_FFF2DC36  ; XREF OUT: 0xFFF2DC36:sub_FFF2DC36
  FFF51693  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51699  ED512B            mov.l   0ACh[r5], r1
  FFF5169C  6606              mov.l   #0, r6
  FFF5169E  05377B00          bsr.a   sub_FFF591D5  ; XREF OUT: 0xFFF591D5:sub_FFF591D5
  FFF516A2  6131              cmp     #3, r1
  FFF516A4  FCDB18            scge.l  r1
  FFF516A7  0562DDFE          bsr.a   sub_FFF3F409  ; XREF OUT: 0xFFF3F409:sub_FFF3F409
  FFF516AB  068401            cmp     [sp].l, r1
  FFF516AE  2207              bgeu.b  loc_FFF516B5  ; XREF OUT: 0xFFF516B5:loc_FFF516B5
  FFF516B0  6616              mov.l   #1, r6
  FFF516B2  F87402            mov.b   #2, [r7]
loc_FFF516B5:
  ; XREF IN: 0xFFF516AE(Code_Near_Jump)
  FFF516B5  EF61              mov.l   r6, r1
  FFF516B7  3F6703            rtsd    #0Ch, r6-r7
