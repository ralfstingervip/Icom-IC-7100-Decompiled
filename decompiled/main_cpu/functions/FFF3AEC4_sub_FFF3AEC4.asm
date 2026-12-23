; ============================================================================
; Function: sub_FFF3AEC4
; Address:  0xFFF3AEC4 - 0xFFF3AF15 (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF280B5 (sub_FFF28066) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3AE65 (sub_FFF3AE65) [Code_Near_Call]
; ============================================================================

sub_FFF3AEC4:
  ; XREF IN: 0xFFF280B5(Code_Near_Call)
  FFF3AEC4  7EA6              push.l  r6
  FFF3AEC6  399FFF            bsr.w   sub_FFF3AE65  ; XREF OUT: 0xFFF3AE65:sub_FFF3AE65
  FFF3AEC9  7546FF            mov.l   #-1, r6
  FFF3AECC  EF14              mov.l   r1, r4
  FFF3AECE  7501FF            cmp     #-1, r1
  FFF3AED1  203F              beq.b   loc_FFF3AF10  ; XREF OUT: 0xFFF3AF10:loc_FFF3AF10
  FFF3AED3  FB52AC080000      mov.l   #byte_8AC, r5  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AED9  A8D2              mov.l   8[r5], r2
  FFF3AEDB  7502FF            cmp     #-1, r2
  FFF3AEDE  2032              beq.b   loc_FFF3AF10  ; XREF OUT: 0xFFF3AF10:loc_FFF3AF10
  FFF3AEE0  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AEE6  593130            movu.b  30h[r3], r1
  FFF3AEE9  FB52C6CCF8FF      mov.l   #unk_FFF8CCC6, r5  ; XREF OUT: 0xFFF8CCC6:unk_FFF8CCC6
  FFF3AEEF  FED153            movu.w  [r1, r5], r3
  FFF3AEF2  4324              sub     r2, r4
  FFF3AEF4  EF35              mov.l   r3, r5
  FFF3AEF6  75151F            mul     #1Fh, r5
  FFF3AEF9  6606              mov.l   #0, r6
  FFF3AEFB  4B54              add     r5, r4
  FFF3AEFD  2713              bn.b    loc_FFF3AF10  ; XREF OUT: 0xFFF3AF10:loc_FFF3AF10
  FFF3AEFF  6C15              shll    #1, r5
  FFF3AF01  75463E            mov.l   #3Eh, r6 ; '>'
  FFF3AF04  4754              cmp     r5, r4
  FFF3AF06  240A              bgtu.b  loc_FFF3AF10  ; XREF OUT: 0xFFF3AF10:loc_FFF3AF10
  FFF3AF08  FDA136            shar    #1, r3, r6
  FFF3AF0B  4B46              add     r4, r6
  FFF3AF0D  FC2736            divu    r3, r6
loc_FFF3AF10:
  ; XREF IN: 0xFFF3AED1(Code_Near_Jump), 0xFFF3AEDE(Code_Near_Jump), 0xFFF3AEFD(Code_Near_Jump), 0xFFF3AF06(Code_Near_Jump)
  FFF3AF10  5B61              movu.b  r6, r1
  FFF3AF12  3F6601            rtsd    #4, r6-r6
