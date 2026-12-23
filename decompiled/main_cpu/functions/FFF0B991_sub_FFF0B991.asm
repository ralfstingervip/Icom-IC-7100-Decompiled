; ============================================================================
; Function: sub_FFF0B991
; Address:  0xFFF0B991 - 0xFFF0B9A2 (size=57 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0B991..0xFFF0B9A2 ---
sub_FFF0B991:
  ; XREF IN: 0xFFF7DD38(Data_Offset)
  FFF0B991  7EA6              push.l  r6
  FFF0B993  EF16              mov.l   r1, r6
  FFF0B995  05785200          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF0B999  EF12              mov.l   r1, r2
  FFF0B99B  EF61              mov.l   r6, r1
  FFF0B99D  7EB6              pop     r6
  FFF0B99F  3875F1            bra.w   loc_FFF0AB14  ; XREF OUT: 0xFFF0AB14:loc_FFF0AB14
; --- Chunk 0xFFF0AB14..0xFFF0AB3C ---
loc_FFF0AB14:
  ; XREF IN: 0xFFF0B99F(Code_Near_Jump)
  FFF0AB14  6E67              pushm   r6-r7
  FFF0AB16  6040              sub     #4, sp
  FFF0AB18  DF27              mov.w   r2, r7
  FFF0AB1A  FC0F72            abs     r7, r2
  FFF0AB1D  EF16              mov.l   r1, r6
  FFF0AB1F  EF01              mov.l   sp, r1
  FFF0AB21  5F22              movu.w  r2, r2
  FFF0AB23  05BFFE00          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF0AB27  B00D              movu.b  8+var_7[sp], r5
  FFF0AB29  FD2065            mov.b   r5, [r6+]
  FFF0AB2C  5805              movu.b  8+var_8[sp], r5
  FFF0AB2E  FD2065            mov.b   r5, [r6+]
  FFF0AB31  6107              cmp     #0, r7
  FFF0AB33  FCD069            sclt.b  [r6]
  FFF0AB36  716101            add     #1, r6, r1
  FFF0AB39  3F6703            rtsd    #0Ch, r6-r7
